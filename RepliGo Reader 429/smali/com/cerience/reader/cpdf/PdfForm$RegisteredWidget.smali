.class Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;
.super Ljava/lang/Object;
.source "PdfForm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfForm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RegisteredWidget"
.end annotation


# instance fields
.field private connected:Z

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfForm;

.field private widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfForm;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p2, "annot"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 55
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->this$0:Lcom/cerience/reader/cpdf/PdfForm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 57
    return-void
.end method


# virtual methods
.method isConnected()Z
    .locals 1

    .prologue
    .line 59
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->connected:Z

    return v0
.end method

.method setConnected(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .prologue
    .line 62
    iput-boolean p1, p0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->connected:Z

    .line 63
    return-void
.end method

.method widget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 1

    .prologue
    .line 65
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfForm$RegisteredWidget;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    return-object v0
.end method
