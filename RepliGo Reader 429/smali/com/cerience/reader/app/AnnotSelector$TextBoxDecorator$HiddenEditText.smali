.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;
.super Landroid/widget/EditText;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HiddenEditText"
.end annotation


# instance fields
.field private editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

.field final synthetic this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;Landroid/content/Context;Ljava/lang/String;Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "editor"    # Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .prologue
    .line 1671
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    .line 1672
    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1673
    iput-object p4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1675
    const/high16 v0, 0x10000000

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setImeOptions(I)V

    .line 1676
    invoke-virtual {p0, p3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setText(Ljava/lang/CharSequence;)V

    .line 1677
    return-void
.end method


# virtual methods
.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 1691
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->handleKeyPress(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1692
    const/4 v0, 0x1

    .line 1693
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onMeasure(II)V
    .locals 2
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 1686
    const v0, 0x7fffffff

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setMeasuredDimension(II)V

    .line 1687
    return-void
.end method
