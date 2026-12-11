.class Lcom/cerience/reader/cpdf/PdfField$Passthru;
.super Ljava/lang/Object;
.source "PdfField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Passthru"
.end annotation


# instance fields
.field private kidArray:Lcom/cerience/reader/pdf/PDFArray;

.field private parentRef:Lcom/cerience/reader/pdf/PDFRef;

.field private parsedFieldType:Ljava/lang/String;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfField;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/cpdf/PdfField;)V
    .locals 0

    .prologue
    .line 297
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->this$0:Lcom/cerience/reader/cpdf/PdfField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$Passthru;)V
    .locals 0

    .prologue
    .line 297
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/PdfField$Passthru;-><init>(Lcom/cerience/reader/cpdf/PdfField;)V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/cpdf/PdfField$Passthru;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 299
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->parsedFieldType:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/cpdf/PdfField$Passthru;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0

    .prologue
    .line 300
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/cpdf/PdfField$Passthru;Lcom/cerience/reader/pdf/PDFArray;)V
    .locals 0

    .prologue
    .line 301
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->kidArray:Lcom/cerience/reader/pdf/PDFArray;

    return-void
.end method

.method static synthetic access$4(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 299
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->parsedFieldType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 300
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/cpdf/PdfField$Passthru;)Lcom/cerience/reader/pdf/PDFArray;
    .locals 1

    .prologue
    .line 301
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$Passthru;->kidArray:Lcom/cerience/reader/pdf/PDFArray;

    return-object v0
.end method
