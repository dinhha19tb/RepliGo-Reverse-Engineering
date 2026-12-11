.class Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;
.super Ljava/lang/Object;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InplaceTextEditor"
.end annotation


# static fields
.field static final ACTIVE:I = 0x1

.field static final CS_MOVING:I = 0x4

.field static final CS_SHOW_CURSOR:I = 0x1

.field static final CS_SHOW_HANDLE:I = 0x2

.field static final INACTIVE:I = 0x0

.field static final PAUSED:I = 0x2


# instance fields
.field private annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

.field private cursorHandle:Landroid/graphics/Bitmap;

.field private cursorHandler:Landroid/os/Handler;

.field private cursorState:I

.field private cursorTask:Ljava/lang/Runnable;

.field private editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

.field private hasCandidatesView:Z

.field private keyPress:Z

.field private keyboardSize:I

.field private luminance:I

.field private state:I

.field private textPos:I

.field final synthetic this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

.field private typing:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;)V
    .locals 2
    .param p2, "annot"    # Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .prologue
    .line 1231
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1217
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandler:Landroid/os/Handler;

    .line 1232
    iput-object p2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .line 1233
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->createEditText()V

    .line 1234
    iget-object v0, p1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02007d

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    .line 1235
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1236
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    .line 1237
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;
    .locals 1

    .prologue
    .line 1220
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I
    .locals 1

    .prologue
    .line 1222
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    return v0
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 1217
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V
    .locals 0

    .prologue
    .line 1358
    invoke-direct {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->closeKeyboard()V

    return-void
.end method

.method static synthetic access$12(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;
    .locals 1

    .prologue
    .line 1208
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I
    .locals 1

    .prologue
    .line 1223
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyboardSize:I

    return v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Z
    .locals 1

    .prologue
    .line 1228
    iget-boolean v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->hasCandidatesView:Z

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I
    .locals 1

    .prologue
    .line 1371
    invoke-direct {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getSoftKeyboardSize()I

    move-result v0

    return v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Z)V
    .locals 0

    .prologue
    .line 1228
    iput-boolean p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->hasCandidatesView:Z

    return-void
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V
    .locals 0

    .prologue
    .line 1379
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setSoftKeyboardSize(I)V

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    .locals 1

    .prologue
    .line 1219
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    return-object v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;I)V
    .locals 0

    .prologue
    .line 1222
    iput p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    return-void
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Z)V
    .locals 0

    .prologue
    .line 1226
    iput-boolean p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->typing:Z

    return-void
.end method

.method private closeKeyboard()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1359
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1360
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    .line 1361
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1363
    :cond_0
    invoke-direct {p0, v3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setSoftKeyboardSize(I)V

    .line 1364
    return-void
.end method

.method private getSoftKeyboardSize()I
    .locals 4

    .prologue
    .line 1372
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v1

    .line 1373
    .local v1, "visBottom":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v3, v3, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getVisibleTop()I

    move-result v3

    add-int v0, v2, v3

    .line 1374
    .local v0, "viewBottom":I
    if-ne v0, v1, :cond_0

    .line 1375
    const/4 v2, 0x0

    .line 1376
    :goto_0
    return v2

    :cond_0
    add-int/lit8 v2, v0, -0x1

    sub-int/2addr v2, v1

    goto :goto_0
.end method

.method private isSoftKeyboardVisible()Z
    .locals 2

    .prologue
    .line 1368
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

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

.method private openKeyboard()V
    .locals 5

    .prologue
    .line 1336
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->focusEditText()V

    .line 1337
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1338
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    .line 1339
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    const/4 v2, 0x1

    new-instance v3, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$2;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;Landroid/os/Handler;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;ILandroid/os/ResultReceiver;)Z

    .line 1356
    :cond_0
    return-void
.end method

.method private setSoftKeyboardSize(I)V
    .locals 7
    .param p1, "size"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 1380
    iput p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyboardSize:I

    .line 1381
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v0

    .line 1382
    .local v0, "pageNum":I
    iget v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyboardSize:I

    if-lez v5, :cond_4

    .line 1384
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v5, v0}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 1385
    .local v1, "pageR":Lcom/cerience/reader/render/XYRect;
    const/4 v3, 0x0

    .line 1387
    .local v3, "scrolled":Z
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v5

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-lt v5, v6, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v5}, Lcom/cerience/reader/render/RenderContext;->isHorizontalLayout()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1389
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v5

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v5, v6, :cond_1

    move v2, v4

    .line 1390
    .local v2, "scrollToTop":Z
    :cond_1
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->scrollIntoView(Z)Z

    move-result v3

    .line 1392
    .end local v2    # "scrollToTop":Z
    :cond_2
    if-nez v3, :cond_3

    .line 1393
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v0, v4}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 1410
    .end local v1    # "pageR":Lcom/cerience/reader/render/XYRect;
    .end local v3    # "scrolled":Z
    :cond_3
    :goto_0
    return-void

    .line 1395
    :cond_4
    const/4 v5, 0x2

    iput v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    .line 1396
    iput-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->hasCandidatesView:Z

    .line 1397
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v5

    if-ne v0, v5, :cond_3

    .line 1402
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v5}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1404
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v5, v5, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v0, v4}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto :goto_0

    .line 1406
    :cond_5
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v4, v4, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4, v2, v2, v2}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto :goto_0
.end method


# virtual methods
.method activate(II)V
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const v4, 0x7fffffff

    const/4 v3, -0x1

    .line 1300
    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    if-nez v1, :cond_0

    .line 1301
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->calcLuminance()V

    .line 1302
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->addEditText()V

    .line 1305
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->openKeyboard()V

    .line 1306
    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    .line 1308
    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    if-ne v1, v3, :cond_3

    .line 1309
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v1, v4, v4}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharObjPos(II)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1312
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v2, v2, 0x1

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1314
    :cond_2
    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    if-nez v1, :cond_4

    const/16 v0, 0x3e8

    .line 1315
    .local v0, "delay":I
    :goto_1
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->startCursor(I)V

    .line 1316
    const/4 v1, 0x1

    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    .line 1317
    return-void

    .line 1310
    .end local v0    # "delay":I
    :cond_3
    if-eq p1, v3, :cond_1

    if-eq p2, v3, :cond_1

    .line 1311
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharObjPos(II)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    goto :goto_0

    .line 1314
    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method

.method addEditText()V
    .locals 2

    .prologue
    .line 1282
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1283
    .local v0, "layout":Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1284
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->bringToFront()V

    .line 1285
    return-void
.end method

.method calcLuminance()V
    .locals 8

    .prologue
    .line 1510
    const/4 v3, 0x0

    .line 1511
    .local v3, "invert":Z
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 1513
    .local v1, "color":I
    if-nez v1, :cond_0

    .line 1515
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 1516
    const/4 v3, 0x1

    .line 1518
    :cond_0
    shr-int/lit8 v6, v1, 0x10

    and-int/lit16 v5, v6, 0xff

    .line 1519
    .local v5, "red":I
    shr-int/lit8 v6, v1, 0x8

    and-int/lit16 v2, v6, 0xff

    .line 1520
    .local v2, "green":I
    and-int/lit16 v0, v1, 0xff

    .line 1523
    .local v0, "blue":I
    mul-int v6, v5, v5

    mul-int/lit16 v6, v6, 0xf1

    div-int/lit16 v6, v6, 0x3e8

    mul-int v7, v2, v2

    mul-int/lit16 v7, v7, 0x2b3

    div-int/lit16 v7, v7, 0x3e8

    add-int/2addr v6, v7

    mul-int v7, v0, v0

    mul-int/lit8 v7, v7, 0x44

    div-int/lit16 v7, v7, 0x3e8

    add-int/2addr v6, v7

    int-to-float v4, v6

    .line 1524
    .local v4, "lum":F
    invoke-static {v4}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v6

    float-to-int v6, v6

    iput v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->luminance:I

    .line 1527
    if-eqz v3, :cond_1

    .line 1528
    iget v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->luminance:I

    rsub-int v6, v6, 0xff

    iput v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->luminance:I

    .line 1529
    :cond_1
    return-void
.end method

.method createEditText()V
    .locals 4

    .prologue
    .line 1244
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getContents()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;Landroid/content/Context;Ljava/lang/String;Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    .line 1245
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    new-instance v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$1;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1279
    return-void
.end method

.method deactivate()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1320
    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1321
    const/4 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorState(IZ)V

    .line 1322
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->stopCursor()V

    .line 1323
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    if-eqz v0, :cond_0

    .line 1324
    invoke-direct {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->closeKeyboard()V

    .line 1325
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->removeEditText()V

    .line 1327
    :cond_0
    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    .line 1328
    return-void
.end method

.method draw(Landroid/graphics/Canvas;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1632
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1634
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 1635
    .local v6, "paint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->luminance:I

    const/16 v2, 0x82

    if-ge v1, v2, :cond_2

    .line 1636
    const v1, -0x333334

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1638
    :goto_0
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1639
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, v1, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v1, v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, v2, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v2, v2

    div-float v12, v1, v2

    .line 1640
    .local v12, "scale":F
    const/high16 v1, 0x40400000    # 3.0f

    const v2, 0x3f4ccccd    # 0.8f

    add-float/2addr v2, v12

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v15

    .line 1641
    .local v15, "strokeWidth":F
    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1643
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v10

    .line 1644
    .local v10, "pageNum":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 1645
    .local v11, "r":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontHeight()I

    move-result v7

    .line 1646
    .local v7, "cursorHeight":I
    div-int/lit8 v8, v7, 0xa

    .line 1647
    .local v8, "cursorOffset":I
    iget v1, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v16, v1, v8

    .line 1648
    .local v16, "y1":I
    add-int v1, v16, v7

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v3, v3, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v17

    .line 1649
    .local v17, "y2":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v0, v16

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 1650
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v2, v2

    move/from16 v0, v16

    int-to-float v3, v0

    invoke-virtual {v1, v10, v2, v3}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v13

    .line 1651
    .local v13, "screenPt1":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v2, v2

    move/from16 v0, v17

    int-to-float v3, v0

    invoke-virtual {v1, v10, v2, v3}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v14

    .line 1652
    .local v14, "screenPt2":Landroid/graphics/Point;
    float-to-int v1, v15

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 1653
    .local v9, "halfWidth":I
    iget v1, v13, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v9

    int-to-float v2, v1

    iget v1, v13, Landroid/graphics/Point;->y:I

    int-to-float v3, v1

    iget v1, v14, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v9

    int-to-float v4, v1

    iget v1, v14, Landroid/graphics/Point;->y:I

    int-to-float v5, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1655
    .end local v6    # "paint":Landroid/graphics/Paint;
    .end local v7    # "cursorHeight":I
    .end local v8    # "cursorOffset":I
    .end local v9    # "halfWidth":I
    .end local v10    # "pageNum":I
    .end local v11    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v12    # "scale":F
    .end local v13    # "screenPt1":Landroid/graphics/Point;
    .end local v14    # "screenPt2":Landroid/graphics/Point;
    .end local v15    # "strokeWidth":F
    .end local v16    # "y1":I
    .end local v17    # "y2":I
    :cond_0
    const/4 v1, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1656
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 1657
    .restart local v6    # "paint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 1658
    .restart local v11    # "r":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontHeight()I

    move-result v7

    .line 1659
    .restart local v7    # "cursorHeight":I
    div-int/lit8 v8, v7, 0xa

    .line 1660
    .restart local v8    # "cursorOffset":I
    iget v1, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v16, v1, v8

    .line 1661
    .restart local v16    # "y1":I
    add-int v1, v16, v7

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v3, v3, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v17

    .line 1662
    .restart local v17    # "y2":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v1, v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v2

    iget v3, v11, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    move/from16 v0, v17

    int-to-float v4, v0

    invoke-virtual {v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v14

    .line 1663
    .restart local v14    # "screenPt2":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    iget v2, v14, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget v3, v14, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1665
    .end local v6    # "paint":Landroid/graphics/Paint;
    .end local v7    # "cursorHeight":I
    .end local v8    # "cursorOffset":I
    .end local v11    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "screenPt2":Landroid/graphics/Point;
    .end local v16    # "y1":I
    .end local v17    # "y2":I
    :cond_1
    return-void

    .line 1637
    .restart local v6    # "paint":Landroid/graphics/Paint;
    :cond_2
    const/high16 v1, -0x1000000

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_0
.end method

.method drawCursor()V
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1608
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v3

    :goto_0
    iget-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->typing:Z

    or-int/2addr v2, v5

    iget-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    or-int/2addr v2, v5

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v5

    or-int v1, v2, v5

    .line 1609
    .local v1, "showCursor":Z
    invoke-virtual {p0, v4, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorState(IZ)V

    .line 1610
    iget-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    if-nez v2, :cond_2

    if-nez v1, :cond_2

    iget-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->typing:Z

    if-eqz v2, :cond_2

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move v0, v3

    .line 1612
    .local v0, "redraw":Z
    :goto_1
    if-eqz v0, :cond_0

    .line 1614
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 1617
    if-eqz v1, :cond_0

    iget v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyboardSize:I

    if-lez v2, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isSoftKeyboardVisible()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1620
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    new-instance v4, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$4;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$4;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V

    invoke-virtual {v2, v4}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 1627
    :cond_0
    iput-boolean v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->typing:Z

    .line 1628
    iput-boolean v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    .line 1629
    return-void

    .end local v0    # "redraw":Z
    .end local v1    # "showCursor":Z
    :cond_1
    move v2, v4

    .line 1608
    goto :goto_0

    .restart local v1    # "showCursor":Z
    :cond_2
    move v0, v4

    .line 1610
    goto :goto_1
.end method

.method focusEditText()V
    .locals 2

    .prologue
    .line 1295
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->requestFocus()Z

    .line 1296
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v1, v1, 0x1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1297
    return-void
.end method

.method getCursorHandleRect()Lcom/cerience/reader/render/XYRect;
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 1548
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1549
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 1557
    :goto_0
    return-object v1

    .line 1551
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    iget v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 1552
    .local v1, "r":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v2, v2, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v3

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-direct {v4, v7, v7, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->getPageRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 1553
    .local v0, "cursorRect":Landroid/graphics/Rect;
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1554
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1555
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1556
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_0
.end method

.method getCursorState(I)Z
    .locals 1
    .param p1, "flag"    # I

    .prologue
    .line 1561
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public handleKeyPress(ILandroid/view/KeyEvent;)Z
    .locals 10
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v7, 0x0

    const/4 v9, 0x1

    .line 1413
    const/4 v0, 0x0

    .line 1414
    .local v0, "handled":Z
    const/16 v8, 0x14

    if-ne p1, v8, :cond_3

    .line 1415
    iput-boolean v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    .line 1416
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v7, v8}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 1417
    .local v6, "r":Lcom/cerience/reader/render/XYRect;
    iget v7, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v8, v8, 0x2

    add-int v3, v7, v8

    .line 1418
    .local v3, "midPt":I
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontHeight()I

    move-result v9

    add-int/2addr v9, v3

    invoke-virtual {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharObjPos(II)I

    move-result v5

    .line 1419
    .local v5, "pos":I
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v7, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 1421
    .local v4, "newR":Lcom/cerience/reader/render/XYRect;
    iget v7, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v7, v8, :cond_2

    .line 1422
    iput v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1423
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v8, v8, 0x1

    div-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1428
    :goto_0
    const/4 v0, 0x1

    .line 1457
    .end local v3    # "midPt":I
    .end local v4    # "newR":Lcom/cerience/reader/render/XYRect;
    .end local v5    # "pos":I
    .end local v6    # "r":Lcom/cerience/reader/render/XYRect;
    :cond_0
    :goto_1
    if-eqz v0, :cond_1

    .line 1458
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->drawCursor()V

    .line 1459
    :cond_1
    return v0

    .line 1426
    .restart local v3    # "midPt":I
    .restart local v4    # "newR":Lcom/cerience/reader/render/XYRect;
    .restart local v5    # "pos":I
    .restart local v6    # "r":Lcom/cerience/reader/render/XYRect;
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->focusEditText()V

    goto :goto_0

    .line 1429
    .end local v3    # "midPt":I
    .end local v4    # "newR":Lcom/cerience/reader/render/XYRect;
    .end local v5    # "pos":I
    .end local v6    # "r":Lcom/cerience/reader/render/XYRect;
    :cond_3
    const/16 v8, 0x15

    if-ne p1, v8, :cond_5

    .line 1430
    iput-boolean v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    .line 1431
    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    const/4 v9, 0x2

    if-ge v8, v9, :cond_4

    :goto_2
    iput v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1432
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v8, v8, 0x1

    div-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1433
    const/4 v0, 0x1

    .line 1434
    goto :goto_1

    .line 1431
    :cond_4
    iget v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v7, v7, -0x2

    goto :goto_2

    .line 1434
    :cond_5
    const/16 v8, 0x16

    if-ne p1, v8, :cond_8

    .line 1435
    iput-boolean v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    .line 1436
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getContents()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    .line 1437
    .local v1, "length":I
    if-nez v1, :cond_7

    move v2, v7

    .line 1438
    .local v2, "maxPos":I
    :goto_3
    iget v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v7, v7, 0x2

    if-ge v7, v2, :cond_6

    iget v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v2, v7, 0x2

    .end local v2    # "maxPos":I
    :cond_6
    iput v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1439
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v8, v8, 0x1

    div-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1440
    const/4 v0, 0x1

    .line 1441
    goto :goto_1

    .line 1437
    :cond_7
    mul-int/lit8 v7, v1, 0x2

    add-int/lit8 v2, v7, -0x1

    goto :goto_3

    .line 1441
    .end local v1    # "length":I
    :cond_8
    const/16 v7, 0x13

    if-ne p1, v7, :cond_0

    .line 1442
    iput-boolean v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->keyPress:Z

    .line 1443
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v7, v8}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 1444
    .restart local v6    # "r":Lcom/cerience/reader/render/XYRect;
    iget v7, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v8, v8, 0x2

    add-int v3, v7, v8

    .line 1445
    .restart local v3    # "midPt":I
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontHeight()I

    move-result v9

    sub-int v9, v3, v9

    invoke-virtual {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharObjPos(II)I

    move-result v5

    .line 1446
    .restart local v5    # "pos":I
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v7, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 1448
    .restart local v4    # "newR":Lcom/cerience/reader/render/XYRect;
    iget v7, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v7, v8, :cond_9

    .line 1449
    iput v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    .line 1450
    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    iget v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    add-int/lit8 v8, v8, 0x1

    div-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;->setSelection(I)V

    .line 1455
    :goto_4
    const/4 v0, 0x1

    goto/16 :goto_1

    .line 1453
    :cond_9
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->focusEditText()V

    goto :goto_4
.end method

.method inCursorHandle(FF)Z
    .locals 16
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 1532
    const/4 v11, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorState(I)Z

    move-result v11

    if-nez v11, :cond_0

    .line 1533
    const/4 v11, 0x0

    .line 1544
    :goto_0
    return v11

    .line 1535
    :cond_0
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v11, v12}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 1536
    .local v5, "r":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontHeight()I

    move-result v2

    .line 1537
    .local v2, "cursorHeight":I
    div-int/lit8 v3, v2, 0xa

    .line 1538
    .local v3, "cursorOffset":I
    iget v11, v5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v8, v11, v3

    .line 1539
    .local v8, "y1":I
    add-int v11, v8, v2

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v12, v12, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v12, v12, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v13, v13, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v13, v13, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v12, v13

    add-int/lit8 v12, v12, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 1540
    .local v9, "y2":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v11, v11, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v12}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v12

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v13, v13

    int-to-float v14, v9

    invoke-virtual {v11, v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v6

    .line 1541
    .local v6, "screenPt2":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v7, v11

    .line 1542
    .local v7, "xPad":F
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    div-int/lit8 v11, v11, 0x2

    int-to-float v10, v11

    .line 1543
    .local v10, "yPad":F
    new-instance v4, Landroid/graphics/RectF;

    iget v11, v6, Landroid/graphics/Point;->x:I

    int-to-float v11, v11

    sub-float/2addr v11, v7

    iget v12, v6, Landroid/graphics/Point;->y:I

    int-to-float v12, v12

    sub-float/2addr v12, v10

    iget v13, v6, Landroid/graphics/Point;->x:I

    int-to-float v13, v13

    add-float/2addr v13, v7

    iget v14, v6, Landroid/graphics/Point;->y:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandle:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    add-int/2addr v14, v15

    int-to-float v14, v14

    add-float/2addr v14, v10

    invoke-direct {v4, v11, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1544
    .local v4, "handleRect":Landroid/graphics/RectF;
    move/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v4, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v11

    goto/16 :goto_0
.end method

.method isCursorMoving()Z
    .locals 1

    .prologue
    .line 1577
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isEditing()Z
    .locals 1

    .prologue
    .line 1240
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method pause()V
    .locals 2

    .prologue
    .line 1331
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1332
    const/4 v0, 0x2

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->state:I

    .line 1333
    :cond_0
    return-void
.end method

.method removeEditText()V
    .locals 2

    .prologue
    .line 1290
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->bringToFront()V

    .line 1291
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->editText:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1292
    return-void
.end method

.method scrollIntoView(Z)Z
    .locals 18
    .param p1, "scrollToTop"    # Z

    .prologue
    .line 1463
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->textPos:I

    invoke-virtual {v12, v13}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getCharObjRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 1464
    .local v1, "devR":Lcom/cerience/reader/render/XYRect;
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v13, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v12, v13

    add-int/lit8 v8, v12, -0x1

    .line 1465
    .local v8, "x2":I
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v12, v13

    add-int/lit8 v10, v12, -0x1

    .line 1469
    .local v10, "y2":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->annot:Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v12}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getPageNum()I

    move-result v5

    .line 1470
    .local v5, "pageNum":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v12, v12, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    new-instance v13, Lcom/cerience/reader/render/XYRect;

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v17

    invoke-direct/range {v13 .. v17}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v12, v5, v13}, Lcom/cerience/reader/app/RenderView;->getPageRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v4

    .line 1472
    .local v4, "pageDevR":Landroid/graphics/Rect;
    const/4 v9, 0x0

    .line 1473
    .local v9, "xOffset":I
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v13, v4, Landroid/graphics/Rect;->left:I

    if-ge v12, v13, :cond_4

    .line 1474
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/lit8 v12, v12, -0xa

    iget v13, v4, Landroid/graphics/Rect;->left:I

    sub-int v9, v12, v13

    .line 1478
    :cond_0
    :goto_0
    const/4 v11, 0x0

    .line 1479
    .local v11, "yOffset":I
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v13, v4, Landroid/graphics/Rect;->top:I

    if-ge v12, v13, :cond_5

    .line 1480
    iget v12, v1, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/lit8 v12, v12, -0xa

    iget v13, v4, Landroid/graphics/Rect;->top:I

    sub-int v11, v12, v13

    .line 1489
    :cond_1
    :goto_1
    if-eqz p1, :cond_2

    .line 1490
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v12, v12, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-virtual {v12, v5, v13, v14}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v3

    .line 1491
    .local v3, "minOffset":Landroid/graphics/Point;
    iget v12, v3, Landroid/graphics/Point;->y:I

    neg-int v12, v12

    if-ge v11, v12, :cond_2

    .line 1492
    iget v12, v3, Landroid/graphics/Point;->y:I

    neg-int v11, v12

    .line 1496
    .end local v3    # "minOffset":Landroid/graphics/Point;
    :cond_2
    if-nez v9, :cond_3

    if-eqz v11, :cond_6

    .line 1497
    :cond_3
    invoke-virtual {v4, v9, v11}, Landroid/graphics/Rect;->offset(II)V

    .line 1498
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 1499
    .local v7, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v12, Lcom/cerience/reader/render/XYRect;

    iget v13, v4, Landroid/graphics/Rect;->left:I

    iget v14, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v15

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v16

    invoke-direct/range {v12 .. v16}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v7, v12}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1500
    new-instance v6, Lcom/cerience/reader/blocker/PageRect;

    const/4 v12, 0x3

    invoke-direct {v6, v7, v12}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;I)V

    .line 1501
    .local v6, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v12, v12, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12, v6}, Lcom/cerience/reader/app/RenderView;->ensureVisible(Lcom/cerience/reader/blocker/PageRect;)V

    .line 1502
    const/4 v12, 0x1

    .line 1504
    .end local v6    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v7    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :goto_2
    return v12

    .line 1475
    .end local v11    # "yOffset":I
    :cond_4
    iget v12, v4, Landroid/graphics/Rect;->right:I

    if-le v8, v12, :cond_0

    .line 1476
    add-int/lit8 v12, v8, 0xa

    iget v13, v4, Landroid/graphics/Rect;->right:I

    sub-int v9, v12, v13

    goto :goto_0

    .line 1482
    .restart local v11    # "yOffset":I
    :cond_5
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v12, v12, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v14, v14, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v14}, Lcom/cerience/reader/app/RenderView;->getVisibleBottom()I

    move-result v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->this$1:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    iget-object v15, v15, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v15}, Lcom/cerience/reader/app/RenderView;->getVisibleTop()I

    move-result v15

    sub-int/2addr v14, v15

    int-to-float v14, v14

    invoke-virtual {v12, v5, v13, v14}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v2

    .line 1483
    .local v2, "keyboard":Landroid/graphics/Point;
    iget v12, v2, Landroid/graphics/Point;->y:I

    if-le v10, v12, :cond_1

    .line 1484
    add-int/lit8 v12, v10, 0xa

    iget v13, v2, Landroid/graphics/Point;->y:I

    sub-int v11, v12, v13

    goto :goto_1

    .line 1504
    .end local v2    # "keyboard":Landroid/graphics/Point;
    :cond_6
    const/4 v12, 0x0

    goto :goto_2
.end method

.method setCursorHandle(Z)V
    .locals 1
    .param p1, "show"    # Z

    .prologue
    .line 1571
    if-eqz p1, :cond_0

    .line 1572
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    .line 1574
    :goto_0
    return-void

    .line 1573
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    goto :goto_0
.end method

.method setCursorMoving(Z)V
    .locals 1
    .param p1, "moving"    # Z

    .prologue
    .line 1581
    if-eqz p1, :cond_0

    .line 1582
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    .line 1584
    :goto_0
    return-void

    .line 1583
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    goto :goto_0
.end method

.method setCursorState(IZ)V
    .locals 2
    .param p1, "flag"    # I
    .param p2, "enable"    # Z

    .prologue
    .line 1565
    if-eqz p2, :cond_0

    .line 1566
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    .line 1568
    :goto_0
    return-void

    .line 1567
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    xor-int/lit8 v1, p1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorState:I

    goto :goto_0
.end method

.method startCursor(I)V
    .locals 4
    .param p1, "startdelay"    # I

    .prologue
    .line 1587
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 1588
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor$3;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    .line 1596
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1597
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1598
    return-void
.end method

.method stopCursor()V
    .locals 2

    .prologue
    .line 1601
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1602
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->cursorTask:Ljava/lang/Runnable;

    .line 1603
    return-void
.end method
