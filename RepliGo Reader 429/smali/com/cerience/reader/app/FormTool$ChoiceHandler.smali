.class Lcom/cerience/reader/app/FormTool$ChoiceHandler;
.super Lcom/cerience/reader/app/FormTool$FieldHandler;
.source "FormTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FormTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChoiceHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FormTool;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 535
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->this$0:Lcom/cerience/reader/app/FormTool;

    .line 536
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/app/FormTool$FieldHandler;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 537
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/FormTool$ChoiceHandler;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 616
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->lookupFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/FormTool$ChoiceHandler;)V
    .locals 0

    .prologue
    .line 550
    invoke-direct {p0}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->showPicker()V

    return-void
.end method

.method private lookupFieldValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 618
    iget-object v5, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField;->getOptArray()[Ljava/lang/Object;

    move-result-object v3

    .line 619
    .local v3, "options":[Ljava/lang/Object;
    iget-object v5, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField;->getOptExport()[Ljava/lang/String;

    move-result-object v2

    .line 620
    .local v2, "optExports":[Ljava/lang/Object;
    if-eqz v3, :cond_0

    if-eqz v2, :cond_0

    aget-object v5, v2, v4

    if-nez v5, :cond_1

    :cond_0
    move-object v4, p1

    .line 631
    :goto_0
    return-object v4

    .line 623
    :cond_1
    const/4 v0, 0x0

    .line 624
    .local v0, "index":I
    array-length v5, v3

    :goto_1
    if-lt v4, v5, :cond_3

    .line 628
    :cond_2
    array-length v4, v3

    if-ge v0, v4, :cond_4

    .line 629
    aget-object v4, v2, v0

    check-cast v4, Ljava/lang/String;

    goto :goto_0

    .line 624
    :cond_3
    aget-object v1, v3, v4

    .line 625
    .local v1, "obj":Ljava/lang/Object;
    check-cast v1, Ljava/lang/String;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 626
    add-int/lit8 v0, v0, 0x1

    .line 624
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 631
    :cond_4
    const/4 v4, 0x0

    goto :goto_0
.end method

.method private showPicker()V
    .locals 14

    .prologue
    const/4 v10, 0x0

    .line 551
    iget-object v11, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getOptArray()[Ljava/lang/Object;

    move-result-object v7

    .line 552
    .local v7, "options":[Ljava/lang/Object;
    if-eqz v7, :cond_0

    .line 553
    const/4 v2, 0x0

    .line 554
    .local v2, "i":I
    array-length v11, v7

    new-array v5, v11, [Ljava/lang/String;

    .line 555
    .local v5, "items":[Ljava/lang/String;
    array-length v12, v7

    move v11, v10

    move v3, v2

    .end local v2    # "i":I
    .local v3, "i":I
    :goto_0
    if-lt v11, v12, :cond_1

    .line 560
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v11, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v1, v11}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 561
    .local v1, "dlg":Landroid/app/AlertDialog$Builder;
    iget-object v11, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v12, 0x200000

    invoke-virtual {v11, v12}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 562
    array-length v11, v5

    new-array v0, v11, [Z

    .line 563
    .local v0, "checkedItems":[Z
    iget-object v11, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-static {v11}, Lcom/cerience/reader/cpdf/PdfUtils;->getFieldValues(Lcom/cerience/reader/cpdf/PdfField;)[Ljava/lang/String;

    move-result-object v8

    .line 564
    .local v8, "selected":[Ljava/lang/String;
    if-eqz v8, :cond_6

    .line 565
    array-length v11, v8

    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    :goto_1
    if-lt v10, v11, :cond_2

    .line 576
    :goto_2
    new-instance v10, Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;

    invoke-direct {v10, p0, v0}, Lcom/cerience/reader/app/FormTool$ChoiceHandler$1;-><init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Z)V

    invoke-virtual {v1, v5, v0, v10}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    .line 581
    const v10, 0x7f0400cf

    .line 582
    new-instance v11, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;

    invoke-direct {v11, p0, v0, v5}, Lcom/cerience/reader/app/FormTool$ChoiceHandler$2;-><init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Z[Ljava/lang/String;)V

    .line 581
    invoke-virtual {v1, v10, v11}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 601
    const v10, 0x7f0400b4

    const/4 v11, 0x0

    invoke-virtual {v1, v10, v11}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 612
    .end local v0    # "checkedItems":[Z
    .end local v8    # "selected":[Ljava/lang/String;
    :goto_3
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 614
    .end local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    .end local v2    # "i":I
    .end local v5    # "items":[Ljava/lang/String;
    :cond_0
    return-void

    .line 555
    .restart local v3    # "i":I
    .restart local v5    # "items":[Ljava/lang/String;
    :cond_1
    aget-object v6, v7, v11

    .line 556
    .local v6, "obj":Ljava/lang/Object;
    instance-of v13, v6, Ljava/lang/String;

    if-eqz v13, :cond_7

    .line 557
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    check-cast v6, Ljava/lang/String;

    .end local v6    # "obj":Ljava/lang/Object;
    aput-object v6, v5, v3

    .line 555
    :goto_4
    add-int/lit8 v11, v11, 0x1

    move v3, v2

    .end local v2    # "i":I
    .restart local v3    # "i":I
    goto :goto_0

    .line 565
    .end local v3    # "i":I
    .restart local v0    # "checkedItems":[Z
    .restart local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    .restart local v2    # "i":I
    .restart local v8    # "selected":[Ljava/lang/String;
    :cond_2
    aget-object v9, v8, v10

    .line 566
    .local v9, "value":Ljava/lang/String;
    const/4 v2, 0x0

    :goto_5
    array-length v12, v5

    if-lt v2, v12, :cond_3

    .line 565
    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 567
    :cond_3
    aget-object v4, v5, v2

    .line 569
    .local v4, "item":Ljava/lang/String;
    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 570
    const/4 v12, 0x1

    aput-boolean v12, v0, v2

    goto :goto_6

    .line 566
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 603
    .end local v0    # "checkedItems":[Z
    .end local v2    # "i":I
    .end local v4    # "item":Ljava/lang/String;
    .end local v8    # "selected":[Ljava/lang/String;
    .end local v9    # "value":Ljava/lang/String;
    .restart local v3    # "i":I
    :cond_5
    new-instance v10, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;

    invoke-direct {v10, p0, v5}, Lcom/cerience/reader/app/FormTool$ChoiceHandler$3;-><init>(Lcom/cerience/reader/app/FormTool$ChoiceHandler;[Ljava/lang/String;)V

    invoke-virtual {v1, v5, v10}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    goto :goto_3

    .end local v2    # "i":I
    .restart local v0    # "checkedItems":[Z
    .restart local v3    # "i":I
    .restart local v8    # "selected":[Ljava/lang/String;
    :cond_6
    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    goto :goto_2

    .end local v0    # "checkedItems":[Z
    .end local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    .end local v2    # "i":I
    .end local v8    # "selected":[Ljava/lang/String;
    .restart local v3    # "i":I
    .restart local v6    # "obj":Ljava/lang/Object;
    :cond_7
    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    goto :goto_4
.end method


# virtual methods
.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 541
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->isReadOnly()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-super {p0, p1, p2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 542
    .local v0, "handled":Z
    :goto_0
    if-eqz v0, :cond_0

    .line 544
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 545
    invoke-direct {p0}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->showPicker()V

    .line 547
    :cond_0
    return v0

    .line 541
    .end local v0    # "handled":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
