.class public Lcom/cerience/reader/cpdf/PdfTextAnnot;
.super Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.source "PdfTextAnnot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;
    }
.end annotation


# static fields
.field protected static final CURVE_TO:I = 0x3

.field protected static final LINE_TO:I = 0x2

.field protected static final MOVE_TO:I = 0x1

.field protected static STICKY_NOTE_APPEARANCE_STREAM:Ljava/lang/String; = null

.field private static final TEXT_ANNOT_HEIGHT:I = 0x12

.field private static final TEXT_ANNOT_WIDTH:I = 0x14

.field protected static final opsBackground:[I

.field protected static final opsLines:[I

.field protected static final pointsBackground:[F

.field protected static final pointsLine1:[F

.field protected static final pointsLine2:[F

.field protected static final pointsLine3:[F

.field protected static stickyAppearances:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected iconName:Ljava/lang/String;

.field protected open:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/16 v1, 0x1e

    .line 37
    const-string v0, "0 G\n%1 rg\n0 i\n0.60 w\n4 M\n1 j\n0 J\n[] 0 d\n19.62 7.52 m\n19.62 5.72 18.12 4.26 16.28 4.26 c\n9.07 4.25 l\n4.93 0.32 l\n6.03 4.26 l\n3.70 4.26 l\n1.86 4.26 0.36 5.72 0.36 7.52 c\n0.36 14.37 l\n0.36 16.17 1.86 17.63 3.70 17.63 c\n16.28 17.63 l\n18.12 17.63 19.62 16.17 19.62 14.37 c\n19.62 7.52 l\nh\nB\n0 g\n3.87 14.41 m\n3.70 14.41 3.57 14.28 3.57 14.11 c\n3.57 13.95 3.70 13.81 3.87 13.81 c\n16.10 13.81 l\n16.27 13.81 16.41 13.95 16.41 14.11 c\n16.41 14.28 16.27 14.41 16.10 14.41 c\n3.87 14.41 l\nh\nf\n3.87 11.23 m\n3.70 11.23 3.57 11.10 3.57 10.93 c\n3.57 10.76 3.70 10.63 3.87 10.63 c\n16.10 10.63 l\n16.27 10.63 16.41 10.76 16.41 10.93 c\n16.41 11.10 16.27 11.23 16.10 11.23 c\n3.87 11.23 l\nh\nf\n3.87 8.05 m\n3.70 8.05 3.57 7.91 3.57 7.75 c\n3.57 7.58 3.70 7.45 3.87 7.45 c\n12.84 7.45 l\n13.01 7.45 13.15 7.58 13.15 7.75 c\n13.15 7.91 13.01 8.05 12.84 8.05 c\n3.87 8.05 l\nh\nf"

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->STICKY_NOTE_APPEARANCE_STREAM:Ljava/lang/String;

    .line 46
    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsBackground:[I

    .line 47
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsLines:[I

    .line 49
    const/16 v0, 0x28

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsBackground:[F

    .line 53
    new-array v0, v1, [F

    fill-array-data v0, :array_3

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine1:[F

    .line 56
    new-array v0, v1, [F

    fill-array-data v0, :array_4

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine2:[F

    .line 59
    new-array v0, v1, [F

    fill-array-data v0, :array_5

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine3:[F

    .line 64
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    return-void

    .line 46
    nop

    :array_0
    .array-data 4
        0x1
        0x3
        0x2
        0x2
        0x2
        0x2
        0x3
        0x2
        0x3
        0x2
        0x3
        0x2
    .end array-data

    .line 47
    :array_1
    .array-data 4
        0x1
        0x3
        0x3
        0x2
        0x3
        0x3
        0x2
    .end array-data

    .line 49
    :array_2
    .array-data 4
        0x419cf5c3    # 19.62f
        0x40f0a3d7    # 7.52f
        0x419cf5c3    # 19.62f
        0x40b70a3d    # 5.72f
        0x4190f5c3    # 18.12f
        0x408851ec    # 4.26f
        0x41823d71    # 16.28f
        0x408851ec    # 4.26f
        0x41111eb8    # 9.07f
        0x40880000    # 4.25f
        0x409dc28f    # 4.93f
        0x3ea3d70a    # 0.32f
        0x40c0f5c3    # 6.03f
        0x408851ec    # 4.26f
        0x406ccccd    # 3.7f
        0x408851ec    # 4.26f
        0x3fee147b    # 1.86f
        0x408851ec    # 4.26f
        0x3eb851ec    # 0.36f
        0x40b70a3d    # 5.72f
        0x3eb851ec    # 0.36f
        0x40f0a3d7    # 7.52f
        0x3eb851ec    # 0.36f
        0x4165eb85    # 14.37f
        0x3eb851ec    # 0.36f
        0x41815c29    # 16.17f
        0x3fee147b    # 1.86f
        0x418d0a3d    # 17.63f
        0x406ccccd    # 3.7f
        0x418d0a3d    # 17.63f
        0x41823d71    # 16.28f
        0x418d0a3d    # 17.63f
        0x4190f5c3    # 18.12f
        0x418d0a3d    # 17.63f
        0x419cf5c3    # 19.62f
        0x41815c29    # 16.17f
        0x419cf5c3    # 19.62f
        0x4165eb85    # 14.37f
        0x419cf5c3    # 19.62f
        0x40f0a3d7    # 7.52f
    .end array-data

    .line 53
    :array_3
    .array-data 4
        0x4077ae14    # 3.87f
        0x41668f5c    # 14.41f
        0x406ccccd    # 3.7f
        0x41668f5c    # 14.41f
        0x40647ae1    # 3.57f
        0x41647ae1    # 14.28f
        0x40647ae1    # 3.57f
        0x4161c28f    # 14.11f
        0x40647ae1    # 3.57f
        0x415f3333    # 13.95f
        0x406ccccd    # 3.7f
        0x415cf5c3    # 13.81f
        0x4077ae14    # 3.87f
        0x415cf5c3    # 13.81f
        0x4180cccd    # 16.1f
        0x415cf5c3    # 13.81f
        0x418228f6    # 16.27f
        0x415cf5c3    # 13.81f
        0x418347ae    # 16.41f
        0x415f3333    # 13.95f
        0x418347ae    # 16.41f
        0x4161c28f    # 14.11f
        0x418347ae    # 16.41f
        0x41647ae1    # 14.28f
        0x418228f6    # 16.27f
        0x41668f5c    # 14.41f
        0x4180cccd    # 16.1f
        0x41668f5c    # 14.41f
        0x4077ae14    # 3.87f
        0x41668f5c    # 14.41f
    .end array-data

    .line 56
    :array_4
    .array-data 4
        0x4077ae14    # 3.87f
        0x4133ae14    # 11.23f
        0x406ccccd    # 3.7f
        0x4133ae14    # 11.23f
        0x40647ae1    # 3.57f
        0x4131999a    # 11.1f
        0x40647ae1    # 3.57f
        0x412ee148    # 10.93f
        0x40647ae1    # 3.57f
        0x412c28f6    # 10.76f
        0x406ccccd    # 3.7f
        0x412a147b    # 10.63f
        0x4077ae14    # 3.87f
        0x412a147b    # 10.63f
        0x4180cccd    # 16.1f
        0x412a147b    # 10.63f
        0x418228f6    # 16.27f
        0x412a147b    # 10.63f
        0x418347ae    # 16.41f
        0x412c28f6    # 10.76f
        0x418347ae    # 16.41f
        0x412ee148    # 10.93f
        0x418347ae    # 16.41f
        0x4131999a    # 11.1f
        0x418228f6    # 16.27f
        0x4133ae14    # 11.23f
        0x4180cccd    # 16.1f
        0x4133ae14    # 11.23f
        0x4077ae14    # 3.87f
        0x4133ae14    # 11.23f
    .end array-data

    .line 59
    :array_5
    .array-data 4
        0x4077ae14    # 3.87f
        0x4100cccd    # 8.05f
        0x406ccccd    # 3.7f
        0x4100cccd    # 8.05f
        0x40647ae1    # 3.57f
        0x40fd1eb8    # 7.91f
        0x40647ae1    # 3.57f
        0x40f80000    # 7.75f
        0x40647ae1    # 3.57f
        0x40f28f5c    # 7.58f
        0x406ccccd    # 3.7f
        0x40ee6666    # 7.45f
        0x4077ae14    # 3.87f
        0x40ee6666    # 7.45f
        0x414d70a4    # 12.84f
        0x40ee6666    # 7.45f
        0x415028f6    # 13.01f
        0x40ee6666    # 7.45f
        0x41526666    # 13.15f
        0x40f28f5c    # 7.58f
        0x41526666    # 13.15f
        0x40f80000    # 7.75f
        0x41526666    # 13.15f
        0x40fd1eb8    # 7.91f
        0x415028f6    # 13.01f
        0x4100cccd    # 8.05f
        0x414d70a4    # 12.84f
        0x4100cccd    # 8.05f
        0x4077ae14    # 3.87f
        0x4100cccd    # 8.05f
    .end array-data
.end method

.method protected constructor <init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 6
    .param p1, "subtypeA"    # I
    .param p2, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    .line 78
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 79
    iput v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->type:I

    .line 81
    const-string v2, "/Name"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj":Ljava/lang/Object;
    instance-of v2, v1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v2, :cond_0

    .line 82
    check-cast v1, Lcom/cerience/reader/pdf/PDFString;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->iconName:Ljava/lang/String;

    .line 84
    :cond_0
    const-string v2, "/Open"

    invoke-virtual {p2, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 85
    check-cast v1, Ljava/lang/String;

    .end local v1    # "obj":Ljava/lang/Object;
    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->open:Z

    .line 87
    :cond_1
    new-instance v0, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 88
    .local v0, "c":Ljava/lang/Integer;
    sget-object v2, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v2, v0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 89
    sget-object v2, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    new-instance v3, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRootRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v4

    invoke-direct {v3, p0, v4, v5}, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;-><init>(Lcom/cerience/reader/cpdf/PdfTextAnnot;Lcom/cerience/reader/pdf/PDFRef;I)V

    invoke-virtual {v2, v0, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_2
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 1
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "authorA"    # Ljava/lang/String;
    .param p7, "colorA"    # I
    .param p8, "widthA"    # F
    .param p9, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;II",
            "Ljava/lang/String;",
            "IF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 70
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    invoke-direct/range {p0 .. p9}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 71
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->subtype:I

    .line 72
    const/16 v0, 0x1c

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->flags:I

    .line 73
    const-string v0, "Comment"

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->iconName:Ljava/lang/String;

    .line 75
    return-void
.end method

.method static clearStickyNoteAppearances()V
    .locals 1

    .prologue
    .line 360
    sget-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 361
    return-void
.end method

.method private createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;
    .locals 10
    .param p1, "ops"    # [I
    .param p2, "points"    # [Landroid/graphics/PointF;

    .prologue
    .line 364
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 365
    .local v0, "path":Landroid/graphics/Path;
    array-length v9, p1

    .line 366
    .local v9, "length":I
    const/4 v7, 0x0

    .line 367
    .local v7, "cur":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-lt v8, v9, :cond_0

    .line 379
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 380
    return-object v0

    .line 368
    :cond_0
    aget v1, p1, v8

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 369
    aget-object v1, p2, v7

    iget v1, v1, Landroid/graphics/PointF;->x:F

    aget-object v2, p2, v7

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 370
    add-int/lit8 v7, v7, 0x1

    .line 367
    :cond_1
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 371
    :cond_2
    aget v1, p1, v8

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 372
    aget-object v1, p2, v7

    iget v1, v1, Landroid/graphics/PointF;->x:F

    aget-object v2, p2, v7

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 373
    add-int/lit8 v7, v7, 0x1

    .line 374
    goto :goto_1

    :cond_3
    aget v1, p1, v8

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    .line 375
    aget-object v1, p2, v7

    iget v1, v1, Landroid/graphics/PointF;->x:F

    aget-object v2, p2, v7

    iget v2, v2, Landroid/graphics/PointF;->y:F

    add-int/lit8 v3, v7, 0x1

    aget-object v3, p2, v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    add-int/lit8 v4, v7, 0x1

    aget-object v4, p2, v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    add-int/lit8 v5, v7, 0x2

    aget-object v5, p2, v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    add-int/lit8 v6, v7, 0x2

    aget-object v6, p2, v6

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 376
    add-int/lit8 v7, v7, 0x3

    goto :goto_1
.end method

.method public static resetStickyNoteAppearances()V
    .locals 4

    .prologue
    .line 351
    sget-object v2, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;>;"
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 356
    return-void

    .line 352
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;

    .line 353
    .local v1, "ri":Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;
    iget v2, v1, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->source:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 354
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0
.end method

.method private userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 9
    .param p1, "points"    # [Landroid/graphics/PointF;
    .param p2, "translate"    # Landroid/graphics/PointF;

    .prologue
    const v8, 0x40855555

    const/4 v7, 0x0

    .line 295
    array-length v1, p1

    .line 296
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 302
    return-void

    .line 297
    :cond_0
    aget-object v4, p1, v0

    iget v2, v4, Landroid/graphics/PointF;->x:F

    .line 298
    .local v2, "x":F
    const/high16 v4, 0x41900000    # 18.0f

    aget-object v5, p1, v0

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v3, v4, v5

    .line 299
    .local v3, "y":F
    aget-object v4, p1, v0

    mul-float v5, v8, v2

    mul-float v6, v7, v3

    add-float/2addr v5, v6

    iget v6, p2, Landroid/graphics/PointF;->x:F

    add-float/2addr v5, v6

    iput v5, v4, Landroid/graphics/PointF;->x:F

    .line 300
    aget-object v4, p1, v0

    mul-float v5, v7, v2

    mul-float v6, v8, v3

    add-float/2addr v5, v6

    iget v6, p2, Landroid/graphics/PointF;->y:F

    add-float/2addr v5, v6

    iput v5, v4, Landroid/graphics/PointF;->y:F

    .line 296
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;
    .locals 8
    .param p2, "borderWidthA"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<*>;F)",
            "Lcom/cerience/reader/render/XYRect;"
        }
    .end annotation

    .prologue
    .local p1, "devRects":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    const/4 v6, 0x1

    .line 145
    const/4 v5, 0x0

    invoke-virtual {p1, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v5}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 146
    .local v1, "r":Lcom/cerience/reader/render/XYRect;
    const/16 v2, 0x53

    .line 147
    .local v2, "width":I
    const/16 v0, 0x4b

    .line 151
    .local v0, "height":I
    iget v5, v1, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v5, v6, :cond_0

    iget v5, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v5, v6, :cond_0

    .line 153
    iget v5, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x4

    add-int/2addr v5, v6

    sub-int v4, v5, v0

    .line 154
    .local v4, "y":I
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v7

    invoke-direct {v5, v6, v4, v2, v0}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 159
    :goto_0
    return-object v5

    .line 157
    .end local v4    # "y":I
    :cond_0
    iget v5, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    add-int/lit8 v3, v5, -0x29

    .line 158
    .local v3, "x":I
    iget v5, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    add-int/lit8 v4, v5, -0x25

    .line 159
    .restart local v4    # "y":I
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v5, v3, v4, v2, v0}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_0
.end method

.method public contains(IIZ)Z
    .locals 6
    .param p1, "devX"    # I
    .param p2, "devY"    # I
    .param p3, "readMode"    # Z

    .prologue
    .line 115
    if-eqz p3, :cond_1

    .line 116
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/XYRect;

    .line 118
    .local v0, "r":Lcom/cerience/reader/render/XYRect;
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    if-gez v2, :cond_0

    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    const/4 v3, 0x0

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .end local v0    # "r":Lcom/cerience/reader/render/XYRect;
    .local v1, "r":Lcom/cerience/reader/render/XYRect;
    move-object v0, v1

    .line 119
    .end local v1    # "r":Lcom/cerience/reader/render/XYRect;
    .restart local v0    # "r":Lcom/cerience/reader/render/XYRect;
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v2

    .line 121
    .end local v0    # "r":Lcom/cerience/reader/render/XYRect;
    :goto_0
    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v2

    goto :goto_0
.end method

.method protected convertToPointFs([F)[Landroid/graphics/PointF;
    .locals 8
    .param p1, "points"    # [F

    .prologue
    .line 285
    array-length v5, p1

    div-int/lit8 v3, v5, 0x2

    .line 286
    .local v3, "length":I
    new-array v4, v3, [Landroid/graphics/PointF;

    .line 287
    .local v4, "out":[Landroid/graphics/PointF;
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v0, 0x0

    .local v0, "cur":I
    move v1, v0

    .end local v0    # "cur":I
    .local v1, "cur":I
    :goto_0
    if-lt v2, v3, :cond_0

    .line 290
    return-object v4

    .line 288
    :cond_0
    new-instance v5, Landroid/graphics/PointF;

    add-int/lit8 v0, v1, 0x1

    .end local v1    # "cur":I
    .restart local v0    # "cur":I
    aget v6, p1, v1

    add-int/lit8 v1, v0, 0x1

    .end local v0    # "cur":I
    .restart local v1    # "cur":I
    aget v7, p1, v0

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    aput-object v5, v4, v2

    .line 287
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 3

    .prologue
    .line 344
    sget-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->STICKY_NOTE_APPEARANCE_STREAM:Ljava/lang/String;

    const-string v1, "%1"

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 17
    .param p1, "rectA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "rectIndex"    # I
    .param p3, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 231
    new-instance v14, Ljava/util/Vector;

    invoke-direct {v14}, Ljava/util/Vector;-><init>()V

    .line 234
    .local v14, "pathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsBackground:[F

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->convertToPointFs([F)[Landroid/graphics/PointF;

    move-result-object v15

    .line 237
    .local v15, "points":[Landroid/graphics/PointF;
    new-instance v12, Landroid/graphics/PointF;

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    invoke-direct {v12, v3, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 239
    .local v12, "devRotatePt":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v12}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 240
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsBackground:[I

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v15}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v5

    .line 242
    .local v5, "path":Landroid/graphics/Path;
    const/high16 v4, 0x40200000    # 2.5f

    .line 243
    .local v4, "strokeWidth":F
    new-instance v16, Landroid/graphics/RectF;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/RectF;-><init>()V

    .line 244
    .local v16, "rectF":Landroid/graphics/RectF;
    const/4 v3, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v5, v0, v3}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 246
    move-object/from16 v0, v16

    iget v3, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v16

    iget v6, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v16

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v4, v9

    invoke-static {v3, v6, v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 247
    .local v2, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v3

    const/4 v6, 0x1

    array-length v7, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 248
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v14, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 250
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const v3, -0xbbbbbc

    const/4 v6, 0x2

    array-length v7, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 251
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v14, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 254
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine1:[F

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->convertToPointFs([F)[Landroid/graphics/PointF;

    move-result-object v15

    .line 255
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v12}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 256
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsLines:[I

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v15}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v5

    .line 257
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const v3, -0xbbbbbc

    const/4 v6, 0x1

    array-length v7, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 258
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v14, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 260
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine2:[F

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->convertToPointFs([F)[Landroid/graphics/PointF;

    move-result-object v15

    .line 261
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v12}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 262
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsLines:[I

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v15}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v5

    .line 263
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const v3, -0xbbbbbc

    const/4 v6, 0x1

    array-length v7, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 264
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v14, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 266
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsLine3:[F

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->convertToPointFs([F)[Landroid/graphics/PointF;

    move-result-object v15

    .line 267
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v12}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 268
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsLines:[I

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v15}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v5

    .line 269
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const v3, -0xbbbbbc

    const/4 v6, 0x1

    array-length v7, v15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 270
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v14, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 272
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opacity:I

    const/16 v6, 0x64

    if-eq v3, v6, :cond_0

    .line 273
    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v11

    .line 274
    .local v11, "count":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    if-lt v13, v11, :cond_1

    .line 279
    .end local v11    # "count":I
    .end local v13    # "i":I
    :cond_0
    invoke-static {v14, v2}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 280
    return-object v14

    .line 275
    .restart local v11    # "count":I
    .restart local v13    # "i":I
    :cond_1
    invoke-virtual {v14, v13}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    check-cast v1, Lcom/cerience/reader/render/PathObj;

    .line 276
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opacity:I

    int-to-double v6, v3

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v8

    invoke-virtual {v1, v6, v7}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 274
    add-int/lit8 v13, v13, 0x1

    goto :goto_0
.end method

.method protected devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 7
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 173
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v1

    .line 174
    .local v1, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    const/16 v0, 0x708

    .line 176
    .local v0, "height":I
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pageNum:I

    invoke-virtual {v1, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 177
    .local v2, "pt1":Lcom/cerience/reader/render/XYPoint;
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget v4, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v5, v0

    const/16 v6, 0x7d0

    invoke-direct {v3, v4, v5, v6, v0}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 178
    .local v3, "r":Lcom/cerience/reader/render/XYRect;
    return-object v3
.end method

.method protected doAppearanceStreamParse()Z
    .locals 1

    .prologue
    .line 305
    const/4 v0, 0x0

    return v0
.end method

.method public getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 3

    .prologue
    .line 207
    sget-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    const/4 v0, 0x0

    .line 210
    :goto_0
    return-object v0

    :cond_0
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    goto :goto_0
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 2

    .prologue
    .line 127
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->hasDevRect()Z

    move-result v0

    if-nez v0, :cond_1

    .line 128
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pageNum:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 132
    :goto_0
    return-object v0

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 132
    :cond_1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    goto :goto_0
.end method

.method public bridge synthetic getDevRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getIRTRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getIRTRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public getNumAppearanceRefs()I
    .locals 3

    .prologue
    .line 199
    sget-object v0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 200
    const/4 v0, 0x0

    .line 201
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->subtype:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getNumRequired(I)I

    move-result v0

    goto :goto_0
.end method

.method public getOutlinePath()Landroid/graphics/Path;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 385
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pointsBackground:[F

    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->convertToPointFs([F)[Landroid/graphics/PointF;

    move-result-object v2

    .line 386
    .local v2, "points":[Landroid/graphics/PointF;
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v4, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 387
    .local v0, "devRotatePt":Landroid/graphics/PointF;
    invoke-direct {p0, v2, v0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->userToDevPoints([Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 388
    sget-object v3, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opsBackground:[I

    invoke-direct {p0, v3, v2}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->createPath([I[Landroid/graphics/PointF;)Landroid/graphics/Path;

    move-result-object v1

    .line 389
    .local v1, "path":Landroid/graphics/Path;
    return-object v1
.end method

.method public bridge synthetic getReflowRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 105
    const/4 v0, 0x1

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 110
    const-string v0, "Text"

    return-object v0
.end method

.method protected getType(I)I
    .locals 1
    .param p1, "subtypeA"    # I

    .prologue
    .line 100
    const/4 v0, 0x1

    return v0
.end method

.method public getUserPoint()Lcom/cerience/reader/render/XYPoint;
    .locals 5

    .prologue
    .line 138
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 139
    .local v0, "userR":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v1
.end method

.method public bridge synthetic inReplyTo()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->inReplyTo()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isDisplayable()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isDisplayable()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isInReplyTo()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isInReplyTo()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isMarkup()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isMarkup()Z

    move-result v0

    return v0
.end method

.method public isSupported()Z
    .locals 1

    .prologue
    .line 95
    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    return-void
.end method

.method public setForeColor(I)V
    .locals 4
    .param p1, "colorA"    # I

    .prologue
    .line 183
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setForeColor(I)V

    .line 185
    new-instance v0, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 186
    .local v0, "c":Ljava/lang/Integer;
    sget-object v2, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v2, v0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 188
    const/4 v2, 0x1

    new-array v1, v2, [Lcom/cerience/reader/pdf/PDFRef;

    .line 189
    .local v1, "refs":[Lcom/cerience/reader/pdf/PDFRef;
    const/4 v3, 0x0

    sget-object v2, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v2, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->ref:Lcom/cerience/reader/pdf/PDFRef;

    aput-object v2, v1, v3

    .line 190
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->setRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    .line 195
    .end local v1    # "refs":[Lcom/cerience/reader/pdf/PDFRef;
    :goto_0
    return-void

    .line 193
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->setRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    goto :goto_0
.end method

.method public bridge synthetic setReflowRects(Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setReflowRects(Ljava/util/Vector;)V

    return-void
.end method

.method protected updateRenderObjsColor()V
    .locals 9

    .prologue
    .line 216
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v4

    .line 217
    .local v4, "size":I
    if-lez v4, :cond_0

    .line 219
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->renderObjs:Ljava/util/Vector;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/RenderObj;

    .line 220
    .local v1, "obj":Lcom/cerience/reader/render/RenderObj;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    iput v5, v1, Lcom/cerience/reader/render/RenderObj;->color:I

    .line 221
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->opacity:I

    int-to-double v5, v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    div-double v2, v5, v7

    .line 222
    .local v2, "objOpacity":D
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v4, :cond_1

    .line 227
    .end local v0    # "i":I
    .end local v1    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v2    # "objOpacity":D
    :cond_0
    return-void

    .line 223
    .restart local v0    # "i":I
    .restart local v1    # "obj":Lcom/cerience/reader/render/RenderObj;
    .restart local v2    # "objOpacity":D
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v5, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "obj":Lcom/cerience/reader/render/RenderObj;
    check-cast v1, Lcom/cerience/reader/render/RenderObj;

    .line 224
    .restart local v1    # "obj":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/render/RenderObj;->setFillOpacity(D)V

    .line 222
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 7
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 165
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 167
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->pageNum:I

    invoke-virtual {v0, v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 168
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    const/16 v5, 0x53

    const/16 v6, 0x4b

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v2
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 3
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 324
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRootRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    if-nez v1, :cond_0

    .line 325
    new-instance v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 326
    .local v0, "c":Ljava/lang/Integer;
    sget-object v1, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 328
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    sget-object v1, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;

    iget-object v1, v1, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->ref:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->setRootRef(Lcom/cerience/reader/pdf/PDFRef;)V

    .line 331
    .end local v0    # "c":Ljava/lang/Integer;
    :cond_0
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 333
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->iconName:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->iconName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 334
    const-string v1, "/Name"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 335
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->iconName:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 337
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->open:Z

    if-eqz v1, :cond_2

    .line 338
    const-string v1, "/Open true"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 340
    :cond_2
    return-void
.end method

.method public writeSubObject(I)[B
    .locals 6
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 312
    if-nez p1, :cond_0

    .line 314
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    const/16 v2, 0x7d0

    const/16 v3, 0x708

    invoke-direct {v1, v4, v4, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->writeAppearanceStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v0

    .line 316
    .local v0, "b":[B
    sget-object v1, Lcom/cerience/reader/cpdf/PdfTextAnnot;->stickyAppearances:Ljava/util/Hashtable;

    new-instance v2, Ljava/lang/Integer;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v3, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRootRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v4

    const/4 v5, 0x2

    invoke-direct {v3, p0, v4, v5}, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;-><init>(Lcom/cerience/reader/cpdf/PdfTextAnnot;Lcom/cerience/reader/pdf/PDFRef;I)V

    invoke-virtual {v1, v2, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    .end local v0    # "b":[B
    :goto_0
    return-object v0

    :cond_0
    new-array v0, v4, [B

    goto :goto_0
.end method
