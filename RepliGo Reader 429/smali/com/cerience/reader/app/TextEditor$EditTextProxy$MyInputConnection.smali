.class Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor$EditTextProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyInputConnection"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)V
    .locals 1

    .prologue
    .line 730
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 732
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 733
    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 2
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    .prologue
    .line 760
    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 761
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$2(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v0

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->handleEditorEvent(I)Z

    move-result v0

    .line 764
    :goto_0
    return v0

    .line 762
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$2(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$1(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->allowTextInput(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 763
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result v0

    goto :goto_0

    .line 764
    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 1

    .prologue
    .line 769
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method

.method public performEditorAction(I)Z
    .locals 1
    .param p1, "actionCode"    # I

    .prologue
    .line 743
    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    .line 745
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$2(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->handleEditorEvent(I)Z

    move-result v0

    .line 747
    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->performEditorAction(I)Z

    move-result v0

    goto :goto_0
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 737
    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    .line 738
    .local v0, "handled":Z
    return v0
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 2
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    .prologue
    .line 752
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$EditTextProxy$MyInputConnection;->this$1:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$2(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)Lcom/cerience/reader/app/TextEditor;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$1(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->allowTextInput(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 753
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    .line 754
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
