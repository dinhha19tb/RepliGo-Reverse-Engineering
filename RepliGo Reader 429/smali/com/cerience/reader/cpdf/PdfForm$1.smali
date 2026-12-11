.class Lcom/cerience/reader/cpdf/PdfForm$1;
.super Ljava/lang/Object;
.source "PdfForm.java"

# interfaces
.implements Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/cpdf/PdfForm;->depthIterator(Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfForm;

.field private final synthetic val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfForm;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfForm$1;->this$0:Lcom/cerience/reader/cpdf/PdfForm;

    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfForm$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lcom/cerience/reader/cpdf/PdfField;)Z
    .locals 1
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm$1;->this$0:Lcom/cerience/reader/cpdf/PdfForm;

    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfForm;->access$0(Lcom/cerience/reader/cpdf/PdfForm;)Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm$1;->val$filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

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
