.class Lcom/cerience/reader/cpdf/FontType1;
.super Lcom/cerience/reader/cpdf/BaseFont;
.source "FontType1.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/cpdf/BaseFont;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 26
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "encoding"    # Ljava/lang/String;
    .param p5, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 21
    invoke-direct/range {p0 .. p5}, Lcom/cerience/reader/cpdf/BaseFont;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 22
    return-void
.end method

.method private makeDescriptorDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/16 v6, 0x412

    const/16 v5, -0x109

    .line 80
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v1, v7}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 81
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 83
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v3, 0x5

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 84
    const-string v3, "/FontDescriptor"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 85
    const-string v3, "/Type"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType1;->getBaseFontName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 87
    const-string v3, "/FontName"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 88
    const-string v3, "/Normal"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 89
    const-string v3, "/FontStretch"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 91
    const/4 v3, 0x6

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 92
    const-string v3, "(Droid Sans Fallback)"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 93
    const-string v3, "/FontFamily"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 95
    const/4 v3, 0x1

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 96
    const/16 v3, 0x3c

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 97
    const-string v3, "/StemV"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 98
    const/16 v3, 0x190

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 99
    const-string v3, "/FontWeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 100
    const/16 v3, 0x20

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 101
    const-string v3, "/Flags"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 102
    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 103
    const-string v3, "/Descent"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 104
    iput v6, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 105
    const-string v3, "/Ascent"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 106
    const/16 v3, 0x217

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 107
    const-string v3, "/XHeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 108
    const/16 v3, 0x2ca

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 109
    const-string v3, "/CapHeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 110
    const/4 v3, 0x0

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 111
    const-string v3, "/ItalicAngle"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 113
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-direct {v0, v7}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 114
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v3, -0xcf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 115
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 116
    const/16 v3, 0x4c2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 117
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 119
    const/4 v3, 0x7

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 120
    iput-object v0, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 121
    const-string v3, "/FontBBox"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 123
    return-object v1
.end method


# virtual methods
.method getAssociatedDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/FontType1;->makeDescriptorDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method protected getEncodingObject(I)Ljava/lang/Object;
    .locals 1
    .param p1, "objFormat"    # I

    .prologue
    .line 75
    const-string v0, "/WinAnsiEncoding"

    return-object v0
.end method

.method public getNumRefs()I
    .locals 1

    .prologue
    .line 29
    const/4 v0, 0x3

    return v0
.end method

.method protected makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;
    .locals 5
    .param p1, "objFormat"    # I

    .prologue
    .line 54
    new-instance v0, Lcom/cerience/reader/pdf/PDFDict;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 55
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 57
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v3, 0x5

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 58
    const-string v3, "/Font"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 59
    const-string v3, "/Type"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 60
    const-string v3, "/Type1"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 61
    const-string v3, "/Subtype"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 62
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType1;->getBaseFontName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 63
    const-string v3, "/BaseFont"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 64
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType1;->getRsrcName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 65
    const-string v3, "/Name"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/FontType1;->getEncodingObject(I)Ljava/lang/Object;

    move-result-object v1

    .line 68
    .local v1, "encoding":Ljava/lang/Object;
    if-eqz v1, :cond_0

    .line 69
    const-string v3, "/Encoding"

    invoke-virtual {p0, v0, v3, v1}, Lcom/cerience/reader/cpdf/FontType1;->appendToDict(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;Ljava/lang/Object;)V

    .line 71
    :cond_0
    return-object v0
.end method

.method protected renderToStream(ILjava/io/DataOutputStream;)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 33
    const/4 v0, 0x0

    .line 35
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    if-nez p1, :cond_1

    .line 36
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/FontType1;->makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 41
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType1;->refs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 42
    const/16 v1, 0x20

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 43
    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType1;->refs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 44
    const-string v1, " obj\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 46
    const-string v1, "\nendobj\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 47
    return-void

    .line 37
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType1;->getAssociatedDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    goto :goto_0
.end method
