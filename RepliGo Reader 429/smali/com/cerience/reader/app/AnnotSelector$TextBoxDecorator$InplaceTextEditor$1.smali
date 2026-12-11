.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;
.super Ljava/lang/Object;
.source "AnnotSelector.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->createEditText()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private checkForCandidatesView:Z

.field private prevChar:C

.field final synthetic this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1247
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->checkForCandidatesView:Z

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;
    .locals 1

    .prologue
    .line 1245
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    return-object v0
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 1250
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$1(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1251
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$3(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->checkForCandidatesView:Z

    if-eqz v0, :cond_0

    .line 1253
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    move-result-object v0

    new-instance v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1$1;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;)V

    .line 1261
    const-wide/16 v2, 0x1f4

    .line 1253
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1263
    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 1264
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 7
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    const/16 v6, 0x20

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1266
    add-int v4, p2, p4

    invoke-interface {p1, p2, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1267
    .local v1, "newText":Ljava/lang/String;
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$7(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    move-result-object v5

    invoke-virtual {v5, p2, p3, v1}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->replaceChars(IILjava/lang/String;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$8(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V

    .line 1268
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v4, v3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$9(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Z)V

    .line 1269
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v4, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorHandle(Z)V

    .line 1270
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$12(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->refresh()V

    .line 1271
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v4, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->scrollIntoView(Z)Z

    .line 1272
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$12(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    move-result-object v4

    iget-object v4, v4, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 1274
    if-lez p4, :cond_1

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 1275
    .local v0, "curChar":C
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$3(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->this$2:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v4

    if-lez v4, :cond_0

    if-nez p3, :cond_0

    if-ne p4, v3, :cond_0

    if-eq v0, v6, :cond_0

    iget-char v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->prevChar:C

    if-ne v4, v6, :cond_0

    move v2, v3

    :cond_0
    iput-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->checkForCandidatesView:Z

    .line 1276
    iput-char v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;->prevChar:C

    .line 1277
    return-void

    .end local v0    # "curChar":C
    :cond_1
    move v0, v2

    .line 1274
    goto :goto_0
.end method
