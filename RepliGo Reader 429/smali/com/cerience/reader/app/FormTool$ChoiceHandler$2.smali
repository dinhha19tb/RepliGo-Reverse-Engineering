.class Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;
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

.field private final synthetic val$checkedItems:[Z

.field private final synthetic val$items:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Z[Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iput-object p2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->val$checkedItems:[Z

    iput-object p3, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->val$items:[Ljava/lang/String;

    .line 582
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    const/4 v4, 0x1

    .line 584
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    .line 585
    .local v1, "v":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->val$checkedItems:[Z

    array-length v2, v2

    if-lt v0, v2, :cond_0

    .line 589
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v2

    if-ne v2, v4, :cond_2

    .line 590
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v3, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/cpdf/PdfField;->setStringValue(Ljava/lang/String;)V

    .line 596
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v2, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 597
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v2, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2, v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setDirty(Z)V

    .line 598
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v2, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 599
    return-void

    .line 586
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->val$checkedItems:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_1

    .line 587
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v3, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->val$items:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-static {v2, v3}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->access$0(Lcom/cerience/reader/app/FormTool$ChoiceHandler;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 585
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 591
    :cond_2
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v2

    if-le v2, v4, :cond_3

    .line 592
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v3, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/cpdf/PdfField;->setArrayValue([Ljava/lang/String;)V

    goto :goto_1

    .line 594
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;->this$1:Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    iget-object v2, v2, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->setStringValue(Ljava/lang/String;)V

    goto :goto_1
.end method
