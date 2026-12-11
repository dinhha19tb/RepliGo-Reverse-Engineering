.class Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;
.super Ljava/lang/Object;
.source "PdfWidgetAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnnotAppearanceWriter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

.field widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p2, "w"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 874
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->this$0:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 875
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 876
    return-void
.end method


# virtual methods
.method writeAnnotAppearance(Ljava/io/DataOutputStream;)V
    .locals 5
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 880
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-eqz v2, :cond_0

    .line 881
    const-string v2, "/AP"

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 882
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getEctx()Lcom/cerience/reader/cpdf/EncryptionContext;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Lcom/cerience/reader/cpdf/Appearance;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 885
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 886
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 887
    const-string v2, "/AS "

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 888
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v1

    .line 889
    .local v1, "nameValue":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getAppearanceText()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 890
    invoke-virtual {v1, p1, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 897
    .end local v1    # "nameValue":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    :cond_1
    :goto_0
    return-void

    .line 892
    .restart local v1    # "nameValue":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    :cond_2
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v3, "/Off"

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, p1, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    goto :goto_0

    .line 893
    .end local v1    # "nameValue":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    if-eqz v2, :cond_1

    .line 894
    const-string v2, "/AS "

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 895
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v2, v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v2, p1, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    goto :goto_0
.end method
