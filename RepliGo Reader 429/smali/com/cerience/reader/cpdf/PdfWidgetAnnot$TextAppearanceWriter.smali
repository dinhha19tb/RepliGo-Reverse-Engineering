.class Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;
.super Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;
.source "PdfWidgetAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextAppearanceWriter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p2, "w"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 902
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 903
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 904
    return-void
.end method


# virtual methods
.method writeAnnotAppearance(Ljava/io/DataOutputStream;)V
    .locals 4
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 909
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-eqz v2, :cond_1

    .line 910
    const-string v2, "/AP"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 911
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getEctx()Lcom/cerience/reader/cpdf/EncryptionContext;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/cerience/reader/cpdf/Appearance;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 922
    :cond_0
    :goto_0
    return-void

    .line 913
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 914
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isDirty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 915
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-nez v2, :cond_0

    .line 916
    const-string v2, "/AP"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 917
    new-instance v1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceRefs:[Lcom/cerience/reader/pdf/PDFRef;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 918
    .local v1, "vtAppear":Lcom/cerience/reader/cpdf/Appearance;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getEctx()Lcom/cerience/reader/cpdf/EncryptionContext;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/cerience/reader/cpdf/Appearance;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    goto :goto_0
.end method
