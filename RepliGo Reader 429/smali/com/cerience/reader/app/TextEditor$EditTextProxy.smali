.class Lcom/cerience/reader/app/TextEditor$EditTextProxy;
.super Landroid/widget/EditText;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EditTextProxy"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;,
        Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;,
        Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;
    }
.end annotation


# instance fields
.field protected allowInputConnection:Z

.field private editor:Lcom/cerience/reader/app/TextEditor;

.field protected lengthOverride:Z

.field final synthetic this$0:Lcom/cerience/reader/app/TextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor;Landroid/content/Context;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)V
    .locals 2
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .param p4, "editor"    # Lcom/cerience/reader/app/TextEditor;

    .prologue
    .line 583
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->this$0:Lcom/cerience/reader/app/TextEditor;

    .line 584
    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 585
    iput-object p4, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->editor:Lcom/cerience/reader/app/TextEditor;

    .line 587
    invoke-direct {p0, p3}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->initialize(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 588
    invoke-virtual {p3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->calcImeOptions(Lcom/cerience/reader/cpdf/PdfField;)I

    move-result v0

    .line 589
    .local v0, "options":I
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setImeOptions(I)V

    .line 590
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0

    .prologue
    .line 638
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->initialize(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)V
    .locals 0

    .prologue
    .line 647
    invoke-direct {p0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->terminate()V

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)Lcom/cerience/reader/app/TextEditor;
    .locals 1

    .prologue
    .line 578
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->this$0:Lcom/cerience/reader/app/TextEditor;

    return-object v0
.end method

.method private calcImeOptions(Lcom/cerience/reader/cpdf/PdfField;)I
    .locals 2
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 655
    const/high16 v0, 0x10000000

    .line 656
    .local v0, "options":I
    const/16 v1, 0x1000

    invoke-virtual {p1, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 657
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v1

    invoke-interface {v1}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->hasNextTab()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 658
    or-int/lit8 v0, v0, 0x5

    .line 661
    :cond_0
    :goto_0
    return v0

    .line 659
    :cond_1
    or-int/lit8 v0, v0, 0x6

    goto :goto_0
.end method

.method private calcInputType(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)I
    .locals 4
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 666
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v0

    .line 667
    .local v0, "formatType":I
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    const/16 v3, 0x1000

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 668
    const v1, 0x24001

    .line 688
    .local v1, "inputType":I
    :goto_0
    return v1

    .line 670
    .end local v1    # "inputType":I
    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 671
    const/16 v1, 0x3002

    .line 672
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_1
    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 673
    const/16 v1, 0x14

    .line 674
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_2
    const/4 v2, 0x4

    if-ne v0, v2, :cond_3

    .line 675
    const/16 v1, 0x24

    .line 676
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_3
    const/4 v2, 0x5

    if-ne v0, v2, :cond_4

    .line 677
    const/4 v1, 0x2

    .line 678
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_4
    const/4 v2, 0x6

    if-ne v0, v2, :cond_5

    .line 679
    const/4 v1, 0x2

    .line 680
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_5
    const/4 v2, 0x7

    if-ne v0, v2, :cond_6

    .line 681
    const/4 v1, 0x3

    .line 682
    .restart local v1    # "inputType":I
    goto :goto_0

    .end local v1    # "inputType":I
    :cond_6
    const/16 v2, 0x8

    if-ne v0, v2, :cond_7

    .line 683
    const/4 v1, 0x2

    .line 684
    .restart local v1    # "inputType":I
    goto :goto_0

    .line 686
    .end local v1    # "inputType":I
    :cond_7
    const/16 v1, 0x4001

    .restart local v1    # "inputType":I
    goto :goto_0
.end method

.method private initialize(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 2
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    const/4 v1, 0x1

    .line 639
    iput-boolean v1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowInputConnection:Z

    .line 640
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setInputFilters(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 641
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->calcInputType(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setRawInputType(I)V

    .line 642
    iput-boolean v1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->lengthOverride:Z

    .line 643
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDisplayText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setText(Ljava/lang/CharSequence;)V

    .line 644
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->lengthOverride:Z

    .line 645
    return-void
.end method

.method private setInputFilters(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 10
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    const/16 v9, 0x9

    const/16 v8, 0x8

    const/4 v7, 0x6

    const/4 v6, 0x5

    const/4 v5, 0x1

    .line 692
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    .line 693
    .local v1, "filters":Ljava/util/Vector;, "Ljava/util/Vector<Landroid/text/InputFilter;>;"
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v2

    .line 695
    .local v2, "formatType":I
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v3

    if-eqz v3, :cond_2

    .line 696
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v4

    invoke-direct {v3, p0, p0, v4}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;I)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 704
    :cond_0
    :goto_0
    if-ne v2, v5, :cond_5

    .line 705
    new-instance v3, Landroid/text/method/DigitsKeyListener;

    invoke-direct {v3, v5, v5}, Landroid/text/method/DigitsKeyListener;-><init>(ZZ)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 725
    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    new-array v0, v3, [Landroid/text/InputFilter;

    .line 726
    .local v0, "array":[Landroid/text/InputFilter;
    invoke-virtual {v1, v0}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/text/InputFilter;

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setFilters([Landroid/text/InputFilter;)V

    .line 727
    return-void

    .line 697
    .end local v0    # "array":[Landroid/text/InputFilter;
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v3

    if-ne v3, v8, :cond_3

    .line 698
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;

    const/16 v4, 0xb

    invoke-direct {v3, p0, p0, v4}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;I)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 699
    :cond_3
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v3

    if-ne v3, v6, :cond_4

    .line 700
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;

    invoke-direct {v3, p0, p0, v6}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;I)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 701
    :cond_4
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v3

    if-ne v3, v7, :cond_0

    .line 702
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;

    const/16 v4, 0xa

    invoke-direct {v3, p0, p0, v4}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyLengthFilter;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;I)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 706
    :cond_5
    const/4 v3, 0x3

    if-ne v2, v3, :cond_6

    .line 707
    new-instance v3, Landroid/text/method/DateKeyListener;

    invoke-direct {v3}, Landroid/text/method/DateKeyListener;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 708
    :cond_6
    const/4 v3, 0x4

    if-ne v2, v3, :cond_7

    .line 709
    new-instance v3, Landroid/text/method/TimeKeyListener;

    invoke-direct {v3}, Landroid/text/method/TimeKeyListener;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 710
    :cond_7
    const/4 v3, 0x7

    if-ne v2, v3, :cond_8

    .line 711
    new-instance v3, Landroid/text/method/DialerKeyListener;

    invoke-direct {v3}, Landroid/text/method/DialerKeyListener;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 712
    :cond_8
    if-ne v2, v6, :cond_9

    .line 713
    new-instance v3, Landroid/text/method/DigitsKeyListener;

    invoke-direct {v3}, Landroid/text/method/DigitsKeyListener;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 714
    :cond_9
    if-ne v2, v7, :cond_a

    .line 715
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;

    invoke-direct {v3, p0, p0, v9, v5}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;II)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 716
    :cond_a
    if-ne v2, v8, :cond_1

    .line 717
    new-instance v3, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;

    const/4 v4, 0x2

    invoke-direct {v3, p0, p0, v9, v4}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$DashedNumberKeyListener;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/app/TextEditor$EditTextProxy;II)V

    invoke-virtual {v1, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_1
.end method

.method private terminate()V
    .locals 1

    .prologue
    .line 650
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowInputConnection:Z

    .line 651
    return-void
.end method


# virtual methods
.method allowLengthOverride()Z
    .locals 1

    .prologue
    .line 635
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->lengthOverride:Z

    return v0
.end method

.method public onCheckIsTextEditor()Z
    .locals 1

    .prologue
    .line 631
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowInputConnection:Z

    return v0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1
    .param p1, "outAttrs"    # Landroid/view/inputmethod/EditorInfo;

    .prologue
    .line 622
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->allowInputConnection:Z

    if-nez v0, :cond_0

    .line 623
    const/4 v0, 0x0

    .line 626
    :goto_0
    return-object v0

    .line 624
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$1(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->calcImeOptions(Lcom/cerience/reader/cpdf/PdfField;)I

    move-result v0

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 625
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$1(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->calcInputType(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)I

    move-result v0

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 626
    new-instance v0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;-><init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)V

    goto :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 604
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/app/TextEditor;->handleKeyPress(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 605
    const/4 v0, 0x1

    .line 606
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v2, 0x1

    .line 613
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v1

    .line 614
    .local v1, "uc":I
    const/16 v3, 0x9

    if-eq v1, v3, :cond_1

    const/16 v3, 0x3d

    if-eq p1, v3, :cond_1

    const/4 v0, 0x0

    .line 615
    .local v0, "isTab":Z
    :goto_0
    if-nez v0, :cond_0

    const/16 v3, 0x42

    if-ne p1, v3, :cond_2

    .line 617
    :cond_0
    :goto_1
    return v2

    .end local v0    # "isTab":Z
    :cond_1
    move v0, v2

    .line 614
    goto :goto_0

    .line 617
    .restart local v0    # "isTab":Z
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v2

    goto :goto_1
.end method

.method protected onMeasure(II)V
    .locals 2
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 599
    const v0, 0x7fffffff

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setMeasuredDimension(II)V

    .line 600
    return-void
.end method
