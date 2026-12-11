.class public Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator;
.super Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;
.source "PdfField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RequiredUnfilledIterator"
.end annotation


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V
    .locals 1
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;
    .param p2, "filter"    # Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    .prologue
    .line 1131
    new-instance v0, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;

    invoke-direct {v0, p2}, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;-><init>(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V

    .line 1136
    return-void
.end method
