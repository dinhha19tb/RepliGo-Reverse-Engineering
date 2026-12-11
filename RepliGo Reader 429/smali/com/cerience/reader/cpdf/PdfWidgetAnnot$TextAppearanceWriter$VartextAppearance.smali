.class Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;
.super Lcom/cerience/reader/cpdf/Appearance;
.source "PdfWidgetAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VartextAppearance"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p2, "apRef"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 925
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;->this$1:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;

    .line 926
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/Appearance;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 927
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    invoke-direct {v0, p2}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter$VartextAppearance;->normal:Lcom/cerience/reader/cpdf/ParseObject;

    .line 928
    return-void
.end method
