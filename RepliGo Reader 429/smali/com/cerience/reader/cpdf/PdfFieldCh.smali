.class Lcom/cerience/reader/cpdf/PdfFieldCh;
.super Lcom/cerience/reader/cpdf/PdfField;
.source "PdfFieldCh.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V
    .locals 0
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "type"    # I
    .param p3, "parentA"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 18
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfField;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    .line 19
    return-void
.end method


# virtual methods
.method public hasDropDown()Z
    .locals 2

    .prologue
    .line 58
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFieldCh;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfFieldCh;->flagIsSet(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isMultiSelect()Z
    .locals 1

    .prologue
    .line 63
    const/high16 v0, 0x200000

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfFieldCh;->flagIsSet(I)Z

    move-result v0

    return v0
.end method

.method parseDictionaryValue(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 23
    const/4 v2, 0x0

    .line 24
    .local v2, "result":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    instance-of v5, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_3

    move-object v0, p1

    .line 25
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 26
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    new-array v4, v5, [Ljava/lang/String;

    .line 27
    .local v4, "strArray":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v5, v4

    if-lt v1, v5, :cond_0

    .line 34
    new-instance v2, Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    .end local v2    # "result":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    invoke-direct {v2, p0, v4}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;-><init>(Lcom/cerience/reader/cpdf/PdfField;[Ljava/lang/String;)V

    .line 38
    .end local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    .end local v4    # "strArray":[Ljava/lang/String;
    .restart local v2    # "result":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    :goto_1
    return-object v2

    .line 28
    .restart local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v1    # "i":I
    .restart local v4    # "strArray":[Ljava/lang/String;
    :cond_0
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 29
    .local v3, "str":Ljava/lang/Object;
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 30
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v4, v1

    .line 27
    .end local v3    # "str":Ljava/lang/Object;
    :cond_1
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 31
    .restart local v3    # "str":Ljava/lang/Object;
    :cond_2
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_1

    .line 32
    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    .end local v3    # "str":Ljava/lang/Object;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    goto :goto_2

    .line 36
    .end local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    .end local v4    # "strArray":[Ljava/lang/String;
    :cond_3
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfField;->parseDictionaryValue(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v2

    goto :goto_1
.end method

.method parseOptArray(Lcom/cerience/reader/pdf/PDFArray;)[Ljava/lang/String;
    .locals 4
    .param p1, "optValue"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 43
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-nez v3, :cond_2

    .line 44
    :cond_0
    const/4 v0, 0x0

    .line 53
    :cond_1
    return-object v0

    .line 45
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    new-array v0, v3, [Ljava/lang/String;

    .line 46
    .local v0, "array":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 47
    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 48
    .local v2, "optVal":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_4

    .line 49
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "optVal":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 46
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 50
    .restart local v2    # "optVal":Ljava/lang/Object;
    :cond_4
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_3

    .line 51
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    .end local v2    # "optVal":Ljava/lang/Object;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    goto :goto_1
.end method
