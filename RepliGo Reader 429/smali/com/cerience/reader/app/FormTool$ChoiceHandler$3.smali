.class Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;
.super Ljava/lang/Object;
.source "FormTool.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FormTool$ChoiceHandler;->showPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

.field private final synthetic val$items:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iput-object p2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->val$items:[Ljava/lang/String;

    .line 603
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 605
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->val$items:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-static {v1, v2}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->access$0(Lcom/cerience/reader/app/FormTool$ChoiceHandler;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->setStringValue(Ljava/lang/String;)V

    .line 606
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 607
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setDirty(Z)V

    .line 608
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v0, v0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 609
    return-void
.end method
