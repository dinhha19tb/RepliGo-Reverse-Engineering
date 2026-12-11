.class Lcom/cerience/reader/app/TextEditor;
.super Ljava/lang/Object;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/TextEditor$EditTextProxy;,
        Lcom/cerience/reader/app/TextEditor$TextCursor;,
        Lcom/cerience/reader/app/TextEditor$TextEditorCallback;
    }
.end annotation


# static fields
.field private static final ACTIVE:I = 0x1

.field static final CHAR_TAB:I = 0x9

.field private static final INACTIVE:I = 0x0

.field private static final PAUSED:I = 0x2


# instance fields
.field private callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

.field private cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

.field private editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

.field private handleTextChange:Z

.field private hasCandidatesView:Z

.field private keyboardSize:I

.field private rv:Lcom/cerience/reader/app/RenderView;

.field private state:I

.field private textPos:I

.field private typing:Z

.field private widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor$TextEditorCallback;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .param p3, "callback"    # Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    .prologue
    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    .line 80
    iput-object p3, p0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    .line 81
    invoke-virtual {p0, p2}, Lcom/cerience/reader/app/TextEditor;->createEditText(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    .line 82
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 83
    new-instance v0, Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/app/TextEditor$TextCursor;-><init>(Lcom/cerience/reader/app/TextEditor;Lcom/cerience/reader/app/TextEditor;)V

    iput-object v0, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    .line 84
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->handleTextChange:Z

    .line 85
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    .line 86
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    return-object v0
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/TextEditor;Z)V
    .locals 0

    .prologue
    .line 63
    iput-boolean p1, p0, Lcom/cerience/reader/app/TextEditor;->typing:Z

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/TextEditor;)I
    .locals 1

    .prologue
    .line 61
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/TextEditor;)I
    .locals 1

    .prologue
    .line 66
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    return v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/TextEditor;)I
    .locals 1

    .prologue
    .line 62
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->keyboardSize:I

    return v0
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/TextEditor;)Z
    .locals 1

    .prologue
    .line 65
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->handleTextChange:Z

    return v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/TextEditor;)Z
    .locals 1

    .prologue
    .line 64
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->hasCandidatesView:Z

    return v0
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/TextEditor;Z)V
    .locals 0

    .prologue
    .line 64
    iput-boolean p1, p0, Lcom/cerience/reader/app/TextEditor;->hasCandidatesView:Z

    return-void
.end method

.method private replaceCalculatedFieldValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "match"    # Ljava/lang/String;
    .param p2, "replace"    # Ljava/lang/String;

    .prologue
    .line 132
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    .line 134
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDisplayText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 135
    invoke-virtual {v0, p2}, Lcom/cerience/reader/cpdf/PdfField;->setStringValue(Ljava/lang/String;)V

    .line 136
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 138
    :cond_0
    return-void
.end method


# virtual methods
.method activate(II)V
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const v4, 0x7fffffff

    const/4 v0, 0x0

    const/4 v3, -0x1

    .line 151
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->openKeyboard()V

    .line 153
    const/4 v1, -0x1

    .line 154
    .local v1, "pos":I
    iget v2, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    if-ne v2, v3, :cond_3

    .line 155
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    invoke-interface {v2, v4, v4}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getCharObjPos(II)I

    move-result v1

    .line 159
    :cond_0
    :goto_0
    if-eq v1, v3, :cond_1

    .line 160
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 161
    invoke-virtual {p0, v0, v0}, Lcom/cerience/reader/app/TextEditor;->scrollToField(ZZ)Z

    .line 163
    :cond_1
    iget v2, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    if-nez v2, :cond_2

    const/16 v0, 0x3e8

    .line 164
    .local v0, "delay":I
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/app/TextEditor$TextCursor;->start(I)V

    .line 165
    const/4 v2, 0x1

    iput v2, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    .line 166
    return-void

    .line 156
    .end local v0    # "delay":I
    :cond_3
    if-eq p1, v3, :cond_0

    if-eq p2, v3, :cond_0

    .line 157
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    invoke-interface {v2, p1, p2}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getCharObjPos(II)I

    move-result v1

    goto :goto_0
.end method

.method protected addEditText(Landroid/widget/EditText;)V
    .locals 2
    .param p1, "et"    # Landroid/widget/EditText;

    .prologue
    .line 360
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 361
    .local v0, "layout":Landroid/view/ViewGroup;
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 362
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->bringToFront()V

    .line 363
    return-void
.end method

.method protected calcSoftKeyboardSize()I
    .locals 4

    .prologue
    .line 227
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v1

    .line 228
    .local v1, "visBottom":I
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getVisibleTop()I

    move-result v3

    add-int v0, v2, v3

    .line 229
    .local v0, "viewBottom":I
    if-ne v0, v1, :cond_0

    .line 230
    const/4 v2, 0x0

    .line 231
    :goto_0
    return v2

    :cond_0
    add-int/lit8 v2, v0, -0x1

    sub-int/2addr v2, v1

    goto :goto_0
.end method

.method checkKeyboardVisibility()V
    .locals 1

    .prologue
    .line 221
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->keyboardSize:I

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->isSoftKeyboardVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->setSoftKeyboardSize(I)V

    .line 224
    :cond_0
    return-void
.end method

.method protected closeKeyboard()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 208
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 209
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    .line 210
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 212
    :cond_0
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/TextEditor;->setSoftKeyboardSize(I)V

    .line 213
    return-void
.end method

.method protected createEditText(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/app/TextEditor$EditTextProxy;
    .locals 2
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 313
    new-instance v0, Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1, p0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;-><init>(Lcom/cerience/reader/app/TextEditor;Landroid/content/Context;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)V

    .line 314
    .local v0, "et":Lcom/cerience/reader/app/TextEditor$EditTextProxy;
    new-instance v1, Lcom/cerience/reader/app/TextEditor$2;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/TextEditor$2;-><init>(Lcom/cerience/reader/app/TextEditor;)V

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 355
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->addEditText(Landroid/widget/EditText;)V

    .line 356
    return-object v0
.end method

.method deactivate()V
    .locals 1

    .prologue
    .line 169
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 170
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor$TextCursor;->stop()V

    .line 171
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->closeKeyboard()V

    .line 173
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->removeEditText()V

    .line 175
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    .line 176
    return-void
.end method

.method draw(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 307
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    if-eqz v0, :cond_0

    .line 308
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/TextEditor$TextCursor;->draw(Landroid/graphics/Canvas;)V

    .line 310
    :cond_0
    return-void
.end method

.method protected focusEditText()V
    .locals 2

    .prologue
    .line 374
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->requestFocus()Z

    .line 375
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    iget v1, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setSelection(I)V

    .line 376
    return-void
.end method

.method protected getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 235
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->keyboardSize:I

    return v0
.end method

.method public handleKeyPress(ILandroid/view/KeyEvent;)Z
    .locals 8
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v5, 0x0

    .line 280
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    invoke-interface {v6, p1, p2}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->handleKeyPress(ILandroid/view/KeyEvent;)Z

    move-result v1

    .line 281
    .local v1, "handled":Z
    if-nez v1, :cond_0

    .line 282
    const/16 v6, 0x15

    if-ne p1, v6, :cond_3

    .line 283
    iget v6, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    const/4 v7, 0x2

    if-ge v6, v7, :cond_2

    :goto_0
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 284
    const/4 v1, 0x1

    .line 300
    :cond_0
    :goto_1
    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->isEditing()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 301
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/TextEditor$TextCursor;->invalidate(Z)V

    .line 303
    :cond_1
    return v1

    .line 283
    :cond_2
    iget v5, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v5, v5, -0x2

    goto :goto_0

    .line 285
    :cond_3
    const/16 v6, 0x16

    if-ne p1, v6, :cond_7

    .line 286
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDisplayText()Ljava/lang/String;

    move-result-object v4

    .line 287
    .local v4, "text":Ljava/lang/String;
    if-eqz v4, :cond_5

    .line 288
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    .line 289
    .local v2, "length":I
    if-nez v2, :cond_6

    move v3, v5

    .line 290
    .local v3, "maxPos":I
    :goto_2
    iget v5, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v5, v5, 0x2

    if-ge v5, v3, :cond_4

    iget v5, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v3, v5, 0x2

    .end local v3    # "maxPos":I
    :cond_4
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 292
    .end local v2    # "length":I
    :cond_5
    const/4 v1, 0x1

    .line 293
    goto :goto_1

    .line 289
    .restart local v2    # "length":I
    :cond_6
    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v3, v5, -0x1

    goto :goto_2

    .line 293
    .end local v2    # "length":I
    .end local v4    # "text":Ljava/lang/String;
    :cond_7
    const/16 v5, 0x42

    if-ne p1, v5, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v5

    const/16 v6, 0x1000

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 294
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v5}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    .line 295
    .local v0, "editable":Landroid/text/Editable;
    if-eqz v0, :cond_8

    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->allowTextInput(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 296
    iget v5, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v5, v5, 0x1

    div-int/lit8 v5, v5, 0x2

    const-string v6, "\n"

    invoke-interface {v0, v5, v6}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 297
    :cond_8
    const/4 v1, 0x1

    goto :goto_1
.end method

.method isEditing()Z
    .locals 1

    .prologue
    .line 89
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isScrollableText()Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 93
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    .line 94
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    .line 96
    :cond_0
    :goto_0
    return v1

    :cond_1
    const/high16 v2, 0x800000

    invoke-virtual {v0, v2}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isAutoFontSizing()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0
.end method

.method isSoftKeyboardVisible()Z
    .locals 2

    .prologue
    .line 217
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected isTyping()Z
    .locals 1

    .prologue
    .line 272
    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->typing:Z

    return v0
.end method

.method protected openKeyboard()V
    .locals 5

    .prologue
    .line 185
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->focusEditText()V

    .line 186
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 187
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    .line 188
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    const/4 v2, 0x1

    new-instance v3, Lcom/cerience/reader/app/TextEditor$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/cerience/reader/app/TextEditor$1;-><init>(Lcom/cerience/reader/app/TextEditor;Landroid/os/Handler;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;ILandroid/os/ResultReceiver;)Z

    .line 205
    :cond_0
    return-void
.end method

.method pause()V
    .locals 2

    .prologue
    .line 179
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 180
    const/4 v0, 0x2

    iput v0, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    .line 182
    :cond_0
    return-void
.end method

.method protected removeEditText()V
    .locals 2

    .prologue
    .line 368
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->bringToFront()V

    .line 369
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 370
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$1(Lcom/cerience/reader/app/TextEditor$EditTextProxy;)V

    .line 371
    return-void
.end method

.method protected resetTextScroll()V
    .locals 13

    .prologue
    const/4 v12, 0x0

    .line 458
    iget-object v9, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v9

    const/16 v10, 0x1000

    invoke-virtual {v9, v10}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 459
    iget-object v9, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v4

    .line 460
    .local v4, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iget-object v9, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 461
    .local v5, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    const/4 v1, 0x0

    .line 462
    .local v1, "dy":I
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_3

    .line 471
    :goto_0
    if-lez v1, :cond_2

    .line 472
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_4

    .line 484
    invoke-virtual {v5, v12, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(II)V

    .line 508
    .end local v1    # "dy":I
    .end local v5    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    :cond_2
    :goto_1
    return-void

    .line 462
    .restart local v1    # "dy":I
    .restart local v5    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    :cond_3
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/RenderObj;

    .line 463
    .local v3, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v10, v3, Lcom/cerience/reader/render/TextObj;

    if-eqz v10, :cond_0

    move-object v6, v3

    .line 464
    check-cast v6, Lcom/cerience/reader/render/TextObj;

    .line 465
    .local v6, "textObj":Lcom/cerience/reader/render/TextObj;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 467
    .local v7, "textR":Lcom/cerience/reader/render/XYRect;
    iget v9, v7, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v10, v6, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v10, v10, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v1, v9, v10

    .line 468
    goto :goto_0

    .line 472
    .end local v3    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v6    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v7    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_4
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/RenderObj;

    .line 473
    .restart local v3    # "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v10, v3, Lcom/cerience/reader/render/TextObj;

    if-eqz v10, :cond_1

    move-object v6, v3

    .line 474
    check-cast v6, Lcom/cerience/reader/render/TextObj;

    .line 477
    .restart local v6    # "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v10, v6, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v10, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v11, v1

    iput v11, v10, Lcom/cerience/reader/render/XYRect;->y:I

    .line 478
    invoke-virtual {v6}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v8

    .line 479
    .local v8, "xySize":I
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_2
    if-ge v2, v8, :cond_1

    .line 480
    iget-object v10, v6, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v11, v10, v2

    add-int/2addr v11, v1

    aput v11, v10, v2

    .line 479
    add-int/lit8 v2, v2, 0x2

    goto :goto_2

    .line 487
    .end local v1    # "dy":I
    .end local v2    # "i":I
    .end local v3    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v4    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v5    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    .end local v6    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v8    # "xySize":I
    :cond_5
    iget-object v9, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v4

    .line 488
    .restart local v4    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/RenderObj;

    .line 489
    .restart local v3    # "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v10, v3, Lcom/cerience/reader/render/TextObj;

    if-eqz v10, :cond_6

    move-object v6, v3

    .line 490
    check-cast v6, Lcom/cerience/reader/render/TextObj;

    .line 491
    .restart local v6    # "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v10, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 492
    .restart local v5    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 493
    .restart local v7    # "textR":Lcom/cerience/reader/render/XYRect;
    iget-object v10, v6, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v10, v10, v12

    iget v11, v7, Lcom/cerience/reader/render/XYRect;->x:I

    if-ge v10, v11, :cond_6

    .line 495
    iget v9, v7, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v10, v6, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v10, v10, v12

    sub-int v0, v9, v10

    .line 498
    .local v0, "dx":I
    invoke-virtual {v6}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v8

    .line 499
    .restart local v8    # "xySize":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_3
    if-lt v2, v8, :cond_7

    .line 502
    invoke-virtual {v5, v0, v12}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(II)V

    goto/16 :goto_1

    .line 500
    :cond_7
    iget-object v9, v6, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v10, v9, v2

    add-int/2addr v10, v0

    aput v10, v9, v2

    .line 499
    add-int/lit8 v2, v2, 0x2

    goto :goto_3
.end method

.method protected scrollTextIntoView(I)V
    .locals 28
    .param p1, "pos"    # I

    .prologue
    .line 380
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/TextEditor;->isScrollableText()Z

    move-result v25

    if-eqz v25, :cond_6

    .line 381
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v15

    .line 382
    .local v15, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v16

    check-cast v16, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 383
    .local v16, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v20

    .line 384
    .local v20, "textR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    move/from16 v1, p1

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 385
    .local v3, "charDevR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v25

    const/16 v26, 0x1000

    invoke-virtual/range {v25 .. v26}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v13

    .line 387
    .local v13, "multiLineText":Z
    const/4 v7, 0x0

    .line 388
    .local v7, "dx":I
    if-nez v13, :cond_0

    .line 389
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v25, v0

    iget v0, v3, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v26, v0

    add-int v4, v25, v26

    .line 390
    .local v4, "charX2":I
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v25, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v26, v0

    add-int v17, v25, v26

    .line 394
    .local v17, "right":I
    move/from16 v0, v17

    if-le v4, v0, :cond_0

    .line 395
    sub-int v7, v17, v4

    .line 399
    .end local v4    # "charX2":I
    .end local v17    # "right":I
    :cond_0
    const/4 v8, 0x0

    .line 400
    .local v8, "dy":I
    if-eqz v13, :cond_3

    .line 401
    iget v5, v3, Lcom/cerience/reader/render/XYRect;->y:I

    .line 402
    .local v5, "charY1":I
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    iget v0, v3, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v26, v0

    add-int v6, v25, v26

    .line 403
    .local v6, "charY2":I
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v22, v0

    .line 404
    .local v22, "top":I
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v26, v0

    add-int v2, v25, v26

    .line 405
    .local v2, "bottom":I
    move/from16 v0, v22

    if-lt v5, v0, :cond_1

    if-ge v2, v6, :cond_3

    .line 407
    :cond_1
    invoke-virtual {v15}, Ljava/util/Vector;->size()I

    move-result v18

    .line 408
    .local v18, "size":I
    move/from16 v0, v18

    new-array v0, v0, [I

    move-object/from16 v21, v0

    .line 409
    .local v21, "textYs":[I
    const/4 v9, 0x0

    .line 410
    .local v9, "index":I
    invoke-virtual {v15}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :cond_2
    :goto_0
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-nez v26, :cond_7

    .line 419
    move/from16 v0, v22

    if-ge v5, v0, :cond_a

    .line 420
    move-object/from16 v0, v21

    array-length v0, v0

    move/from16 v26, v0

    const/16 v25, 0x0

    :goto_1
    move/from16 v0, v25

    move/from16 v1, v26

    if-lt v0, v1, :cond_8

    .line 436
    .end local v2    # "bottom":I
    .end local v5    # "charY1":I
    .end local v6    # "charY2":I
    .end local v9    # "index":I
    .end local v18    # "size":I
    .end local v21    # "textYs":[I
    .end local v22    # "top":I
    :cond_3
    :goto_2
    if-nez v7, :cond_4

    if-eqz v8, :cond_6

    .line 437
    :cond_4
    invoke-virtual {v15}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :cond_5
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-nez v26, :cond_c

    .line 450
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v25

    check-cast v25, Lcom/cerience/reader/cpdf/TextRenderer;

    move-object/from16 v0, v25

    invoke-virtual {v0, v7, v8}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(II)V

    .line 453
    .end local v3    # "charDevR":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "dx":I
    .end local v8    # "dy":I
    .end local v13    # "multiLineText":Z
    .end local v15    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v16    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    .end local v20    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_6
    return-void

    .line 410
    .restart local v2    # "bottom":I
    .restart local v3    # "charDevR":Lcom/cerience/reader/render/XYRect;
    .restart local v5    # "charY1":I
    .restart local v6    # "charY2":I
    .restart local v7    # "dx":I
    .restart local v8    # "dy":I
    .restart local v9    # "index":I
    .restart local v13    # "multiLineText":Z
    .restart local v15    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v16    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    .restart local v18    # "size":I
    .restart local v20    # "textR":Lcom/cerience/reader/render/XYRect;
    .restart local v21    # "textYs":[I
    .restart local v22    # "top":I
    :cond_7
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/RenderObj;

    .line 411
    .local v14, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v14, Lcom/cerience/reader/render/TextObj;

    move/from16 v26, v0

    if-eqz v26, :cond_2

    move-object/from16 v19, v14

    .line 412
    check-cast v19, Lcom/cerience/reader/render/TextObj;

    .line 413
    .local v19, "textObj":Lcom/cerience/reader/render/TextObj;
    add-int/lit8 v10, v9, 0x1

    .end local v9    # "index":I
    .local v10, "index":I
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    aput v26, v21, v9

    move v9, v10

    .end local v10    # "index":I
    .restart local v9    # "index":I
    goto :goto_0

    .line 420
    .end local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v19    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_8
    aget v24, v21, v25

    .line 421
    .local v24, "y":I
    move/from16 v0, v24

    if-lt v0, v5, :cond_9

    .line 422
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    sub-int v8, v25, v24

    .line 423
    goto :goto_2

    .line 420
    :cond_9
    add-int/lit8 v25, v25, 0x1

    goto :goto_1

    .line 427
    .end local v24    # "y":I
    :cond_a
    move-object/from16 v0, v21

    array-length v0, v0

    move/from16 v26, v0

    const/16 v25, 0x0

    :goto_3
    move/from16 v0, v25

    move/from16 v1, v26

    if-ge v0, v1, :cond_3

    aget v24, v21, v25

    .line 428
    .restart local v24    # "y":I
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v27, v0

    add-int v27, v27, v24

    move/from16 v0, v27

    if-lt v0, v6, :cond_b

    .line 429
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    sub-int v8, v25, v24

    .line 430
    goto :goto_2

    .line 427
    :cond_b
    add-int/lit8 v25, v25, 0x1

    goto :goto_3

    .line 437
    .end local v2    # "bottom":I
    .end local v5    # "charY1":I
    .end local v6    # "charY2":I
    .end local v9    # "index":I
    .end local v18    # "size":I
    .end local v21    # "textYs":[I
    .end local v22    # "top":I
    .end local v24    # "y":I
    :cond_c
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/RenderObj;

    .line 438
    .restart local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v14, Lcom/cerience/reader/render/TextObj;

    move/from16 v26, v0

    if-eqz v26, :cond_5

    move-object/from16 v19, v14

    .line 439
    check-cast v19, Lcom/cerience/reader/render/TextObj;

    .line 442
    .restart local v19    # "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v27, v0

    add-int v27, v27, v8

    move/from16 v0, v27

    move-object/from16 v1, v26

    iput v0, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 443
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v23

    .line 444
    .local v23, "xySize":I
    const/4 v11, 0x0

    .local v11, "j":I
    move v12, v11

    .end local v11    # "j":I
    .local v12, "j":I
    :goto_4
    move/from16 v0, v23

    if-ge v12, v0, :cond_5

    .line 445
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v26, v0

    add-int/lit8 v11, v12, 0x1

    .end local v12    # "j":I
    .restart local v11    # "j":I
    aget v27, v26, v12

    add-int v27, v27, v7

    aput v27, v26, v12

    .line 446
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v26, v0

    add-int/lit8 v12, v11, 0x1

    .end local v11    # "j":I
    .restart local v12    # "j":I
    aget v27, v26, v11

    add-int v27, v27, v8

    aput v27, v26, v11

    goto :goto_4
.end method

.method protected scrollToField(ZZ)Z
    .locals 25
    .param p1, "scrollToTop"    # Z
    .param p2, "scrollToRight"    # Z

    .prologue
    .line 513
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    move/from16 v20, v0

    invoke-interface/range {v19 .. v20}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 514
    .local v3, "devR":Lcom/cerience/reader/render/XYRect;
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v3, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int v19, v19, v20

    add-int/lit8 v13, v19, -0x1

    .line 515
    .local v13, "x2":I
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    iget v0, v3, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    add-int v19, v19, v20

    add-int/lit8 v16, v19, -0x1

    .line 519
    .local v16, "y2":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v8

    .line 520
    .local v8, "pageNum":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v19, v0

    new-instance v20, Lcom/cerience/reader/render/XYRect;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v23

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v24

    invoke-direct/range {v20 .. v24}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v8, v1}, Lcom/cerience/reader/app/RenderView;->getPageRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v7

    .line 522
    .local v7, "pageDevR":Landroid/graphics/Rect;
    const/4 v14, 0x0

    .line 523
    .local v14, "xOffset":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->callback:Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-object/from16 v19, v0

    invoke-interface/range {v19 .. v19}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getFontHeight()I

    move-result v4

    .line 524
    .local v4, "fontHeight":I
    move v15, v4

    .line 525
    .local v15, "xPad":I
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v20, v0

    move/from16 v0, v19

    move/from16 v1, v20

    if-ge v0, v1, :cond_5

    .line 526
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    sub-int v19, v19, v15

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v20, v0

    sub-int v14, v19, v20

    .line 533
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 534
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 535
    .local v11, "widgetDevR":Lcom/cerience/reader/render/XYRect;
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v11, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int/lit8 v20, v20, -0x1

    add-int v12, v19, v20

    .line 536
    .local v12, "widgetX2":I
    iget v0, v7, Landroid/graphics/Rect;->right:I

    move/from16 v19, v0

    move/from16 v0, v19

    if-le v12, v0, :cond_1

    .line 537
    add-int/lit8 v19, v12, 0xa

    iget v0, v7, Landroid/graphics/Rect;->right:I

    move/from16 v20, v0

    sub-int v14, v19, v20

    .line 539
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    sub-int v19, v19, v15

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v20, v0

    sub-int v19, v19, v20

    move/from16 v0, v19

    invoke-static {v14, v0}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 545
    .end local v11    # "widgetDevR":Lcom/cerience/reader/render/XYRect;
    .end local v12    # "widgetX2":I
    :cond_1
    const/16 v17, 0x0

    .line 546
    .local v17, "yOffset":I
    mul-int/lit8 v19, v4, 0x3

    div-int/lit8 v18, v19, 0x2

    .line 547
    .local v18, "yPad":I
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v20, v0

    move/from16 v0, v19

    move/from16 v1, v20

    if-ge v0, v1, :cond_6

    .line 548
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    sub-int v19, v19, v18

    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v20, v0

    sub-int v17, v19, v20

    .line 557
    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    .line 558
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    const/high16 v21, 0x40a00000    # 5.0f

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-virtual {v0, v8, v1, v2}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v6

    .line 559
    .local v6, "minOffset":Landroid/graphics/Point;
    iget v0, v6, Landroid/graphics/Point;->y:I

    move/from16 v19, v0

    move/from16 v0, v19

    neg-int v0, v0

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_3

    .line 560
    iget v0, v6, Landroid/graphics/Point;->y:I

    move/from16 v19, v0

    move/from16 v0, v19

    neg-int v0, v0

    move/from16 v17, v0

    .line 564
    .end local v6    # "minOffset":Landroid/graphics/Point;
    :cond_3
    if-nez v14, :cond_4

    if-eqz v17, :cond_7

    .line 565
    :cond_4
    move/from16 v0, v17

    invoke-virtual {v7, v14, v0}, Landroid/graphics/Rect;->offset(II)V

    .line 566
    new-instance v10, Ljava/util/Vector;

    invoke-direct {v10}, Ljava/util/Vector;-><init>()V

    .line 567
    .local v10, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v20, v0

    iget v0, v7, Landroid/graphics/Rect;->top:I

    move/from16 v21, v0

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v22

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v23

    invoke-direct/range {v19 .. v23}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 568
    new-instance v9, Lcom/cerience/reader/blocker/PageRect;

    const/16 v19, 0x3

    move/from16 v0, v19

    invoke-direct {v9, v10, v0}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;I)V

    .line 569
    .local v9, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v9}, Lcom/cerience/reader/app/RenderView;->ensureVisible(Lcom/cerience/reader/blocker/PageRect;)V

    .line 570
    const/16 v19, 0x1

    .line 572
    .end local v9    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v10    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :goto_2
    return v19

    .line 527
    .end local v17    # "yOffset":I
    .end local v18    # "yPad":I
    :cond_5
    iget v0, v7, Landroid/graphics/Rect;->right:I

    move/from16 v19, v0

    move/from16 v0, v19

    if-le v13, v0, :cond_0

    .line 528
    add-int v19, v13, v15

    iget v0, v7, Landroid/graphics/Rect;->right:I

    move/from16 v20, v0

    sub-int v14, v19, v20

    .line 530
    iget v0, v3, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v7, Landroid/graphics/Rect;->left:I

    move/from16 v20, v0

    sub-int v19, v19, v20

    move/from16 v0, v19

    invoke-static {v14, v0}, Ljava/lang/Math;->min(II)I

    move-result v14

    goto/16 :goto_0

    .line 550
    .restart local v17    # "yOffset":I
    .restart local v18    # "yPad":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v21

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/app/RenderView;->getVisibleTop()I

    move-result v22

    sub-int v21, v21, v22

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-virtual {v0, v8, v1, v2}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v5

    .line 551
    .local v5, "keyboard":Landroid/graphics/Point;
    iget v0, v5, Landroid/graphics/Point;->y:I

    move/from16 v19, v0

    move/from16 v0, v16

    move/from16 v1, v19

    if-le v0, v1, :cond_2

    .line 552
    add-int v19, v16, v18

    iget v0, v5, Landroid/graphics/Point;->y:I

    move/from16 v20, v0

    sub-int v17, v19, v20

    goto/16 :goto_1

    .line 572
    .end local v5    # "keyboard":Landroid/graphics/Point;
    :cond_7
    const/16 v19, 0x0

    goto :goto_2
.end method

.method protected setSoftKeyboardSize(I)V
    .locals 8
    .param p1, "size"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 239
    iput p1, p0, Lcom/cerience/reader/app/TextEditor;->keyboardSize:I

    .line 240
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v0

    .line 241
    .local v0, "pageNum":I
    iget v6, p0, Lcom/cerience/reader/app/TextEditor;->keyboardSize:I

    if-lez v6, :cond_4

    .line 243
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6, v0}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 244
    .local v1, "pageR":Lcom/cerience/reader/render/XYRect;
    const/4 v3, 0x0

    .line 246
    .local v3, "scrolled":Z
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v6

    iget v7, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-lt v6, v7, :cond_0

    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6}, Lcom/cerience/reader/render/RenderContext;->isHorizontalLayout()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 248
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v6

    iget v7, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v6, v7, :cond_3

    move v2, v4

    .line 249
    .local v2, "scrollToTop":Z
    :goto_0
    invoke-virtual {p0, v2, v5}, Lcom/cerience/reader/app/TextEditor;->scrollToField(ZZ)Z

    move-result v3

    .line 251
    .end local v2    # "scrollToTop":Z
    :cond_1
    if-nez v3, :cond_2

    .line 252
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v0, v4}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 269
    .end local v1    # "pageR":Lcom/cerience/reader/render/XYRect;
    .end local v3    # "scrolled":Z
    :cond_2
    :goto_1
    return-void

    .restart local v1    # "pageR":Lcom/cerience/reader/render/XYRect;
    .restart local v3    # "scrolled":Z
    :cond_3
    move v2, v5

    .line 248
    goto :goto_0

    .line 254
    .end local v1    # "pageR":Lcom/cerience/reader/render/XYRect;
    .end local v3    # "scrolled":Z
    :cond_4
    const/4 v6, 0x2

    iput v6, p0, Lcom/cerience/reader/app/TextEditor;->state:I

    .line 255
    iput-boolean v5, p0, Lcom/cerience/reader/app/TextEditor;->hasCandidatesView:Z

    .line 256
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v6

    if-ne v0, v6, :cond_2

    .line 261
    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 263
    iget-object v5, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v0, v4}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto :goto_1

    .line 265
    :cond_5
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4, v5, v5, v5}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto :goto_1
.end method

.method setText(Ljava/lang/String;)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 125
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isTextField()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isCalculatedField()Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v2}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    .local v0, "newText":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setText(Ljava/lang/CharSequence;)V

    .line 129
    .end local v0    # "newText":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method setTextPos(I)V
    .locals 2
    .param p1, "pos"    # I

    .prologue
    .line 141
    iput p1, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    .line 142
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 143
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    iget v1, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->setSelection(I)V

    .line 144
    iget v0, p0, Lcom/cerience/reader/app/TextEditor;->textPos:I

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->scrollTextIntoView(I)V

    .line 145
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor$TextCursor;->calcDevRect()V

    .line 147
    :cond_0
    return-void
.end method

.method protected setTyping(Z)V
    .locals 0
    .param p1, "typing"    # Z

    .prologue
    .line 276
    iput-boolean p1, p0, Lcom/cerience/reader/app/TextEditor;->typing:Z

    .line 277
    return-void
.end method

.method setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 2
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eq p1, v0, :cond_3

    .line 101
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v0, :cond_1

    .line 103
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isCalculatedField()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    const-string v0, ""

    const-string v1, "0"

    invoke-direct {p0, v0, v1}, Lcom/cerience/reader/app/TextEditor;->replaceCalculatedFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->isScrollableText()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor;->resetTextScroll()V

    .line 108
    :cond_1
    if-eqz p1, :cond_3

    .line 111
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->handleTextChange:Z

    .line 112
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 113
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isCalculatedField()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 114
    const-string v0, "0"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/cerience/reader/app/TextEditor;->replaceCalculatedFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->editText:Lcom/cerience/reader/app/TextEditor$EditTextProxy;

    invoke-static {v0, p1}, Lcom/cerience/reader/app/TextEditor$EditTextProxy;->access$0(Lcom/cerience/reader/app/TextEditor$EditTextProxy;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 116
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor;->cursor:Lcom/cerience/reader/app/TextEditor$TextCursor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/TextEditor$TextCursor;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 118
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 119
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/TextEditor;->handleTextChange:Z

    .line 122
    :cond_3
    return-void
.end method
