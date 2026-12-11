.class public Lcom/cerience/reader/cpdf/PdfFieldBtn;
.super Lcom/cerience/reader/cpdf/PdfField;
.source "PdfFieldBtn.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V
    .locals 0
    .param p1, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "type"    # I
    .param p3, "parentA"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 16
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfField;-><init>(Lcom/cerience/reader/pdf/PDFRef;ILcom/cerience/reader/cpdf/PdfField;)V

    .line 17
    return-void
.end method


# virtual methods
.method public getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .locals 1

    .prologue
    .line 21
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 22
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    return-object v0
.end method

.method public isCheckBox()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 32
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->getType()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsClear(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x8000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsClear(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPushButton()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 27
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->getType()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsSet(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRadioButton()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 37
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->getType()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsClear(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x8000

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsSet(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRadiosInUnison()Z
    .locals 1

    .prologue
    .line 42
    const/high16 v0, 0x2000000

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfFieldBtn;->flagIsSet(I)Z

    move-result v0

    return v0
.end method
