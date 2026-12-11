.class Lcom/cerience/reader/app/RenderView$23;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showAnnotDeleteDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 4960
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 4963
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4964
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->removeAnnotObj(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 4965
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 4966
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->redrawAnnotations()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4970
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_0
    return-void

    .line 4967
    :catch_0
    move-exception v1

    .line 4968
    .local v1, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$23;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f040045

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method
