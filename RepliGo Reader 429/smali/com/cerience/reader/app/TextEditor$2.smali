.class Lcom/cerience/reader/app/TextEditor$2;
.super Ljava/lang/Object;
.source "TextEditor.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/TextEditor;->createEditText(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private checkForCandidatesView:Z

.field private prevChar:C

.field final synthetic this$0:Lcom/cerience/reader/app/TextEditor;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 316
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$2;->checkForCandidatesView:Z

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TextEditor$2;)Lcom/cerience/reader/app/TextEditor;
    .locals 1

    .prologue
    .line 314
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    return-object v0
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 319
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$7(Lcom/cerience/reader/app/TextEditor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$6(Lcom/cerience/reader/app/TextEditor;)I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$8(Lcom/cerience/reader/app/TextEditor;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$2;->checkForCandidatesView:Z

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$5(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    move-result-object v0

    new-instance v1, Lcom/cerience/reader/app/TextEditor$2$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/TextEditor$2$1;-><init>(Lcom/cerience/reader/app/TextEditor$2;)V

    .line 330
    const-wide/16 v2, 0x1f4

    .line 322
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 333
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
    .line 334
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 8
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    const/16 v7, 0x20

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 337
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/TextEditor;->access$7(Lcom/cerience/reader/app/TextEditor;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 338
    add-int v5, p2, p4

    invoke-interface {p1, p2, v5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 339
    .local v1, "newText":Ljava/lang/CharSequence;
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v5

    invoke-interface {v5, v1, p2, p3}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->textChanged(Ljava/lang/CharSequence;II)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 340
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    add-int/2addr v5, p2

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v2, v5, -0x1

    .line 341
    .local v2, "pos":I
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    const/4 v6, -0x1

    if-ne v2, v6, :cond_0

    move v2, v3

    .end local v2    # "pos":I
    :cond_0
    invoke-virtual {v5, v2}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 342
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5, v4}, Lcom/cerience/reader/app/TextEditor;->access$10(Lcom/cerience/reader/app/TextEditor;Z)V

    .line 343
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v5, v3, v3}, Lcom/cerience/reader/app/TextEditor;->scrollToField(ZZ)Z

    .line 344
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/TextEditor;->access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 345
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/TextEditor;->access$8(Lcom/cerience/reader/app/TextEditor;)Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor$2;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v5}, Lcom/cerience/reader/app/TextEditor;->access$6(Lcom/cerience/reader/app/TextEditor;)I

    move-result v5

    if-lez v5, :cond_2

    if-nez p3, :cond_2

    if-ne p4, v4, :cond_2

    .line 347
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 348
    .local v0, "curChar":C
    if-eq v0, v7, :cond_1

    iget-char v5, p0, Lcom/cerience/reader/app/TextEditor$2;->prevChar:C

    if-ne v5, v7, :cond_1

    move v3, v4

    :cond_1
    iput-boolean v3, p0, Lcom/cerience/reader/app/TextEditor$2;->checkForCandidatesView:Z

    .line 349
    iput-char v0, p0, Lcom/cerience/reader/app/TextEditor$2;->prevChar:C

    .line 353
    .end local v0    # "curChar":C
    .end local v1    # "newText":Ljava/lang/CharSequence;
    :cond_2
    return-void
.end method
