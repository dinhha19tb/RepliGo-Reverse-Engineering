.class Lcom/cerience/reader/pdf/BuiltinFont;
.super Ljava/lang/Object;
.source "BuiltinFont.java"


# instance fields
.field ascent:S

.field baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

.field bbox:[S

.field defaultBaseEnc:[Ljava/lang/String;

.field descent:S

.field flags:I

.field name:Ljava/lang/String;

.field private widths:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/pdf/BuiltinFontWidth;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V
    .locals 5
    .param p1, "nameA"    # Ljava/lang/String;
    .param p2, "defaultBaseEncA"    # [Ljava/lang/String;
    .param p3, "ascentA"    # I
    .param p4, "descentA"    # I
    .param p5, "xMin"    # I
    .param p6, "yMin"    # I
    .param p7, "xMax"    # I
    .param p8, "yMax"    # I
    .param p9, "widthsA"    # [Lcom/cerience/reader/pdf/BuiltinFontWidth;
    .param p10, "flagsA"    # I
    .param p11, "fofiFontArray"    # Lcom/cerience/reader/fofi/FoFiFontArray;

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/4 v2, 0x4

    new-array v2, v2, [S

    iput-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    .line 53
    iput-object p1, p0, Lcom/cerience/reader/pdf/BuiltinFont;->name:Ljava/lang/String;

    .line 54
    iput-object p2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->defaultBaseEnc:[Ljava/lang/String;

    .line 55
    int-to-short v2, p3

    iput-short v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->ascent:S

    .line 56
    int-to-short v2, p4

    iput-short v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->descent:S

    .line 57
    iget-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    const/4 v3, 0x0

    int-to-short v4, p5

    aput-short v4, v2, v3

    .line 58
    iget-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    const/4 v3, 0x1

    int-to-short v4, p6

    aput-short v4, v2, v3

    .line 59
    iget-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    const/4 v3, 0x2

    int-to-short v4, p7

    aput-short v4, v2, v3

    .line 60
    iget-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    const/4 v3, 0x3

    int-to-short v4, p8

    aput-short v4, v2, v3

    .line 61
    new-instance v2, Ljava/util/Hashtable;

    const/16 v3, 0x12c

    invoke-direct {v2, v3}, Ljava/util/Hashtable;-><init>(I)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->widths:Ljava/util/Hashtable;

    .line 62
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p9

    if-lt v1, v2, :cond_0

    .line 65
    iput p10, p0, Lcom/cerience/reader/pdf/BuiltinFont;->flags:I

    .line 66
    invoke-virtual/range {p11 .. p11}, Lcom/cerience/reader/fofi/FoFiFontArray;->getFont()[B

    move-result-object v0

    .line 67
    .local v0, "fontBytes":[B
    array-length v2, v0

    invoke-static {v0, v2}, Lcom/cerience/reader/fofi/FoFiTrueType;->make([BI)Lcom/cerience/reader/fofi/FoFiTrueType;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    .line 69
    return-void

    .line 63
    .end local v0    # "fontBytes":[B
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/BuiltinFont;->widths:Ljava/util/Hashtable;

    aget-object v3, p9, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BuiltinFontWidth;->getName()Ljava/lang/String;

    move-result-object v3

    aget-object v4, p9, v1

    invoke-virtual {v2, v3, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method getWidth(Ljava/lang/String;)Lcom/cerience/reader/pdf/BuiltinFontWidth;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 72
    iget-object v0, p0, Lcom/cerience/reader/pdf/BuiltinFont;->widths:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/BuiltinFontWidth;

    return-object v0
.end method
