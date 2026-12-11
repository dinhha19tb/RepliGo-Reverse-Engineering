.class Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;
.super Ljava/lang/Object;
.source "PdfField.java"

# interfaces
.implements Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator;-><init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    .line 1131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lcom/cerience/reader/cpdf/PdfField;)Z
    .locals 1
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 1133
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->isRequired()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$RequiredUnfilledIterator$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    invoke-interface {v0, p1}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;->accept(Lcom/cerience/reader/cpdf/PdfField;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
