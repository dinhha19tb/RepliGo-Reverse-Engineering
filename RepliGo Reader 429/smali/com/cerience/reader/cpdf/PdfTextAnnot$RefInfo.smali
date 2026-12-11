.class Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;
.super Ljava/lang/Object;
.source "PdfTextAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfTextAnnot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefInfo"
.end annotation


# static fields
.field static final SOURCE_PDF:I = 0x1

.field static final SOURCE_USER:I = 0x2


# instance fields
.field ref:Lcom/cerience/reader/pdf/PDFRef;

.field source:I

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfTextAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfTextAnnot;Lcom/cerience/reader/pdf/PDFRef;I)V
    .locals 0
    .param p2, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "sourceA"    # I

    .prologue
    .line 399
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->this$0:Lcom/cerience/reader/cpdf/PdfTextAnnot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 400
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 401
    iput p3, p0, Lcom/cerience/reader/cpdf/PdfTextAnnot$RefInfo;->source:I

    .line 402
    return-void
.end method
