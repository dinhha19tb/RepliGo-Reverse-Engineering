.class Lcom/cerience/reader/cpdf/FontType0;
.super Lcom/cerience/reader/cpdf/BaseFont;
.source "FontType0.java"


# static fields
.field private static DroidSansFallbackJWidths:Ljava/lang/String;

.field private static DroidSansFallbackKWidths:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    const-string v0, "1[261 269 402 644 550 824 703 226 300 300 550 550 250 320 269 375 550 550 550 550 550 550 550 550 550 550 269 269 550 550 550 425 867 609 621 601 683 527 492 691 703 339 269 578 492 871 730 742 578 742 589 519 519 699 566 882 546 527 539 304] 62[304 531 410 578 531 585 464 585 535 328 519 589 257 257 496 257 894 589 578 585 585 398 453 339 589 480 746 500 488 441 355 550 355 550] 97[375] 101[269] 107[550] 117[269] 126[425] 129[410] 134[207] 139[851 332] 142[742] 144[351 832] 148[578] 150[601 320] 154[832] 157[332 332] 160[332 738 738 738] 179[683] 192[578 531 531] 200[535 535 535] 204[257 257] 208[578] 210[578 578] 216[589 589] 219[589] 221[585] 645[578] 647[578] 694[550 550 550] 707[429] 720[484] 778[656]"

    sput-object v0, Lcom/cerience/reader/cpdf/FontType0;->DroidSansFallbackJWidths:Ljava/lang/String;

    .line 25
    const-string v0, "1[261 269 402 644 550 824 703 226 300 300 550 550 250 320 269 375 550 550 550 550 550 550 550 550 550 550 269 269 550 550 550 425 867 609 621 601 683 527 492 691 703 339 269 578 492 871 730 742 578 742 589 519 519 699 566 882 546 527 539 304 375 304 531 410 578 531 585 464 585 535 328 519 589 257 257 496 257 894 589 578 585 585 398 453 339 589 480 746 500 488 441 355 550 355 550] 107[578] 130[550 550 550] 138[429] 155[484] 199[578] 206[207] 208[269 425] 214[550] 244[656] 666[851 683 332] 673[742] 675[351 578] 748[738] 751[738 738] 757[832] 759[578] 766[578] 768[601 585] 842[332 332 332]"

    sput-object v0, Lcom/cerience/reader/cpdf/FontType0;->DroidSansFallbackKWidths:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 32
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/cpdf/BaseFont;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 33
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
    .line 28
    invoke-direct/range {p0 .. p5}, Lcom/cerience/reader/cpdf/BaseFont;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 29
    return-void
.end method

.method private makeDescendantArray(I)Lcom/cerience/reader/pdf/PDFArray;
    .locals 4
    .param p1, "objFormat"    # I

    .prologue
    const/4 v3, 0x1

    .line 96
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 98
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .line 99
    .local v1, "descendants":Ljava/lang/Object;
    if-ne p1, v3, :cond_0

    .line 100
    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/FontType0;->makeDescendantDict(I)Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v1

    .line 103
    .end local v1    # "descendants":Ljava/lang/Object;
    :goto_0
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 105
    return-object v0

    .line 101
    .restart local v1    # "descendants":Ljava/lang/Object;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/FontType0;->refs:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0
.end method

.method private makeDescendantDict(I)Lcom/cerience/reader/pdf/PDFDict;
    .locals 8
    .param p1, "objFormat"    # I

    .prologue
    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 109
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 110
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 112
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v5, 0x5

    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 113
    const-string v5, "/Font"

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 114
    const-string v5, "/Type"

    invoke-virtual {v1, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 116
    const-string v5, "/CIDFontType0"

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 117
    const-string v5, "/Subtype"

    invoke-virtual {v1, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 119
    const-string v5, "/DroidSansFallback"

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 120
    const-string v5, "/BaseFont"

    invoke-virtual {v1, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 122
    iput v7, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 123
    const/16 v5, 0x3e8

    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 124
    const-string v5, "/DW"

    invoke-virtual {v1, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 126
    new-instance v3, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v3, v6}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 127
    .local v3, "sysInfoDict":Lcom/cerience/reader/pdf/PDFDict;
    const/4 v5, 0x4

    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 128
    const-string v5, "/Supplement"

    invoke-virtual {v3, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 129
    const/4 v5, 0x6

    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 130
    iget-object v5, p0, Lcom/cerience/reader/cpdf/FontType0;->encoding:Ljava/lang/String;

    const-string v6, "UniJIS-UCS2-H"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 131
    new-instance v5, Lcom/cerience/reader/pdf/PDFString;

    const-string v6, "Japan1"

    invoke-direct {v5, v6}, Lcom/cerience/reader/pdf/PDFString;-><init>(Ljava/lang/String;)V

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 133
    :goto_0
    const-string v5, "/Ordering"

    invoke-virtual {v3, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 134
    new-instance v5, Lcom/cerience/reader/pdf/PDFString;

    const-string v6, "Adobe"

    invoke-direct {v5, v6}, Lcom/cerience/reader/pdf/PDFString;-><init>(Ljava/lang/String;)V

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 135
    const-string v5, "/Registry"

    invoke-virtual {v3, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 136
    const/16 v5, 0x8

    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 137
    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 138
    const-string v5, "/CIDSystemInfo"

    invoke-virtual {v1, v5, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 141
    if-ne p1, v7, :cond_1

    .line 142
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/FontType0;->makeDescriptorDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 144
    :goto_1
    const-string v5, "/FontDescriptor"

    invoke-virtual {p0, v1, v5, v0}, Lcom/cerience/reader/cpdf/FontType0;->appendToDict(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;Ljava/lang/Object;)V

    .line 147
    if-ne p1, v7, :cond_2

    .line 148
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/FontType0;->makeWidthsArray()Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v4

    .line 150
    :goto_2
    const-string v5, "/W"

    invoke-virtual {p0, v1, v5, v4}, Lcom/cerience/reader/cpdf/FontType0;->appendToDict(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;Ljava/lang/Object;)V

    .line 152
    return-object v1

    .line 132
    :cond_0
    new-instance v5, Lcom/cerience/reader/pdf/PDFString;

    const-string v6, "Korea1"

    invoke-direct {v5, v6}, Lcom/cerience/reader/pdf/PDFString;-><init>(Ljava/lang/String;)V

    iput-object v5, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto :goto_0

    .line 143
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/cpdf/FontType0;->refs:Ljava/util/ArrayList;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    .local v0, "descriptor":Ljava/lang/Object;
    goto :goto_1

    .line 149
    .end local v0    # "descriptor":Ljava/lang/Object;
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/cpdf/FontType0;->refs:Ljava/util/ArrayList;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "widths":Ljava/lang/Object;
    goto :goto_2
.end method

.method private makeDescriptorDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/16 v6, 0x412

    const/16 v5, -0x109

    .line 156
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v1, v7}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 157
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 159
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v3, 0x5

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 160
    const-string v3, "/FontDescriptor"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 161
    const-string v3, "/Type"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 162
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType0;->getBaseFontName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 163
    const-string v3, "/FontName"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 164
    const-string v3, "/Normal"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 165
    const-string v3, "/FontStretch"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 167
    const/4 v3, 0x6

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 168
    const-string v3, "(Droid Sans Fallback)"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 169
    const-string v3, "/FontFamily"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 171
    const/4 v3, 0x1

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 172
    const/16 v3, 0x3c

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 173
    const-string v3, "/StemV"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 174
    const/16 v3, 0x190

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 175
    const-string v3, "/FontWeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 176
    const/16 v3, 0x20

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 177
    const-string v3, "/Flags"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 178
    iput v5, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 179
    const-string v3, "/Descent"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 180
    iput v6, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 181
    const-string v3, "/Ascent"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 182
    const/16 v3, 0x217

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 183
    const-string v3, "/XHeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 184
    const/16 v3, 0x2ca

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 185
    const-string v3, "/CapHeight"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 186
    const/4 v3, 0x0

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 187
    const-string v3, "/ItalicAngle"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 189
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-direct {v0, v7}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 190
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v3, -0xcf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 191
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 192
    const/16 v3, 0x4c2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 193
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 195
    const/4 v3, 0x7

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 196
    iput-object v0, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 197
    const-string v3, "/FontBBox"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 199
    return-object v1
.end method

.method private makeWidthsArray()Lcom/cerience/reader/pdf/PDFArray;
    .locals 12

    .prologue
    .line 203
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 205
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    iget-object v10, p0, Lcom/cerience/reader/cpdf/FontType0;->encoding:Ljava/lang/String;

    const-string v11, "UniJIS-UCS2-H"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    sget-object v9, Lcom/cerience/reader/cpdf/FontType0;->DroidSansFallbackJWidths:Ljava/lang/String;

    .line 206
    .local v9, "widths":Ljava/lang/String;
    :goto_0
    move-object v2, v0

    .line 207
    .local v2, "curArray":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v4, 0x0

    .line 208
    .local v4, "i":I
    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lt v4, v10, :cond_1

    .line 232
    return-object v0

    .line 205
    .end local v2    # "curArray":Lcom/cerience/reader/pdf/PDFArray;
    .end local v4    # "i":I
    .end local v9    # "widths":Ljava/lang/String;
    :cond_0
    sget-object v9, Lcom/cerience/reader/cpdf/FontType0;->DroidSansFallbackKWidths:Ljava/lang/String;

    goto :goto_0

    .line 209
    .restart local v2    # "curArray":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v4    # "i":I
    .restart local v9    # "widths":Ljava/lang/String;
    :cond_1
    invoke-virtual {v9, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 210
    .local v1, "ch":C
    const/16 v10, 0x5b

    if-ne v1, v10, :cond_2

    .line 211
    new-instance v8, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v10, 0x0

    invoke-direct {v8, v10}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 212
    .local v8, "subarray":Lcom/cerience/reader/pdf/PDFArray;
    move-object v2, v8

    .line 213
    add-int/lit8 v4, v4, 0x1

    .line 214
    goto :goto_1

    .end local v8    # "subarray":Lcom/cerience/reader/pdf/PDFArray;
    :cond_2
    const/16 v10, 0x5d

    if-ne v1, v10, :cond_3

    .line 215
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 216
    move-object v2, v0

    .line 217
    add-int/lit8 v4, v4, 0x1

    .line 218
    goto :goto_1

    :cond_3
    const/16 v10, 0x20

    if-ne v1, v10, :cond_4

    .line 219
    add-int/lit8 v4, v4, 0x1

    .line 220
    goto :goto_1

    .line 221
    :cond_4
    const/16 v10, 0x20

    invoke-virtual {v9, v10, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 222
    .local v7, "nextSpace":I
    const/4 v10, -0x1

    if-eq v7, v10, :cond_5

    .line 223
    :goto_2
    const/16 v10, 0x5b

    invoke-virtual {v9, v10, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 224
    .local v6, "nextOpenBracket":I
    const/4 v10, -0x1

    if-eq v6, v10, :cond_6

    .line 225
    :goto_3
    const/16 v10, 0x5d

    invoke-virtual {v9, v10, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 226
    .local v5, "nextCloseBracket":I
    const/4 v10, -0x1

    if-eq v5, v10, :cond_7

    .line 227
    :goto_4
    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 228
    .local v3, "end":I
    invoke-virtual {v9, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 229
    move v4, v3

    goto :goto_1

    .line 222
    .end local v3    # "end":I
    .end local v5    # "nextCloseBracket":I
    .end local v6    # "nextOpenBracket":I
    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v7

    goto :goto_2

    .line 224
    .restart local v6    # "nextOpenBracket":I
    :cond_6
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v6

    goto :goto_3

    .line 226
    .restart local v5    # "nextCloseBracket":I
    :cond_7
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v5

    goto :goto_4
.end method


# virtual methods
.method getLineSpacing(I)I
    .locals 1
    .param p1, "leading"    # I

    .prologue
    .line 47
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontType0;->getFontHeight()I

    move-result v0

    return v0
.end method

.method public getNumRefs()I
    .locals 1

    .prologue
    .line 51
    const/4 v0, 0x4

    return v0
.end method

.method getRsrcName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType0;->name:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType0;->encoding:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getSubtype()Ljava/lang/String;
    .locals 1

    .prologue
    .line 37
    const-string v0, "Type0"

    return-object v0
.end method

.method protected makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;
    .locals 5
    .param p1, "objFormat"    # I

    .prologue
    .line 76
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 77
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 79
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v3, 0x5

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 80
    const-string v3, "/Font"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 81
    const-string v3, "/Type"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 82
    const-string v3, "/Type0"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 83
    const-string v3, "/Subtype"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 84
    const-string v3, "/DroidSansFallback"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 85
    const-string v3, "/BaseFont"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/cerience/reader/cpdf/FontType0;->encoding:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 87
    const-string v3, "/Encoding"

    invoke-virtual {v1, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 89
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/FontType0;->makeDescendantArray(I)Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v0

    .line 90
    .local v0, "descendants":Lcom/cerience/reader/pdf/PDFArray;
    const-string v3, "/DescendantFonts"

    invoke-virtual {p0, v1, v3, v0}, Lcom/cerience/reader/cpdf/FontType0;->appendToDict(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;Ljava/lang/Object;)V

    .line 92
    return-object v1
.end method

.method protected renderToStream(ILjava/io/DataOutputStream;)V
    .locals 3
    .param p1, "index"    # I
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x2

    .line 55
    const/4 v0, 0x0

    .line 57
    .local v0, "obj":Ljava/lang/Object;
    if-nez p1, :cond_1

    .line 58
    invoke-virtual {p0, v2}, Lcom/cerience/reader/cpdf/FontType0;->makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 67
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType0;->refs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 68
    const/16 v1, 0x20

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 69
    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontType0;->refs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 70
    const-string v1, " obj\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 72
    const-string v1, "\nendobj\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 73
    return-void

    .line 59
    .restart local v0    # "obj":Ljava/lang/Object;
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 60
    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/FontType0;->makeDescendantDict(I)Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 61
    .local v0, "obj":Lcom/cerience/reader/pdf/PDFDict;
    goto :goto_0

    .local v0, "obj":Ljava/lang/Object;
    :cond_2
    if-ne p1, v2, :cond_3

    .line 62
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/FontType0;->makeDescriptorDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 63
    .local v0, "obj":Lcom/cerience/reader/pdf/PDFDict;
    goto :goto_0

    .local v0, "obj":Ljava/lang/Object;
    :cond_3
    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    .line 64
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/FontType0;->makeWidthsArray()Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v0

    .local v0, "obj":Lcom/cerience/reader/pdf/PDFArray;
    goto :goto_0
.end method
