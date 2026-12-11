.class public Lcom/cerience/reader/app/SaveAsDialog;
.super Landroid/app/AlertDialog;
.source "SaveAsDialog.java"


# instance fields
.field private ctx:Landroid/content/Context;

.field private ignoreDismiss:Z

.field private pathBtn:Landroid/widget/Button;

.field private renameEdit:Landroid/widget/EditText;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 34
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 36
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog;->ctx:Landroid/content/Context;

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 39
    .local v2, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 40
    .local v0, "inflator":Landroid/view/LayoutInflater;
    const v4, 0x7f030023

    invoke-virtual {v0, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 42
    .local v3, "view":Landroid/view/View;
    const v4, 0x7f070055

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->pathBtn:Landroid/widget/Button;

    .line 44
    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v4

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 45
    .local v1, "path":Ljava/lang/String;
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->ctx:Landroid/content/Context;

    invoke-static {v4, v5}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 47
    invoke-static {}, Lcom/cerience/reader/app/Device;->getStorageRoot()Ljava/lang/String;

    move-result-object v1

    .line 51
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->pathBtn:Landroid/widget/Button;

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->pathBtn:Landroid/widget/Button;

    new-instance v5, Lcom/cerience/reader/app/SaveAsDialog$1;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/SaveAsDialog$1;-><init>(Lcom/cerience/reader/app/SaveAsDialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    const v4, 0x7f070050

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    .line 77
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    invoke-virtual {v4, v7, v5}, Landroid/widget/EditText;->setSelection(II)V

    .line 79
    const v4, 0x7f04007e

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/SaveAsDialog;->setTitle(I)V

    .line 80
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/SaveAsDialog;->setView(Landroid/view/View;)V

    .line 83
    const/4 v4, -0x1

    const v5, 0x7f04007d

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 84
    new-instance v6, Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-direct {v6, p0, p2, p1}, Lcom/cerience/reader/app/SaveAsDialog$2;-><init>(Lcom/cerience/reader/app/SaveAsDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V

    .line 83
    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/SaveAsDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 163
    const/4 v4, -0x2

    const v5, 0x7f0400b4

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 164
    new-instance v6, Lcom/cerience/reader/app/SaveAsDialog$3;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/SaveAsDialog$3;-><init>(Lcom/cerience/reader/app/SaveAsDialog;)V

    .line 163
    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/SaveAsDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 172
    iget-object v4, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    new-instance v5, Lcom/cerience/reader/app/SaveAsDialog$4;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/SaveAsDialog$4;-><init>(Lcom/cerience/reader/app/SaveAsDialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 185
    return-void

    .line 49
    :cond_0
    sget-char v4, Ljava/io/File;->separatorChar:C

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    invoke-virtual {v1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->pathBtn:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/SaveAsDialog;Z)V
    .locals 0

    .prologue
    .line 31
    iput-boolean p1, p0, Lcom/cerience/reader/app/SaveAsDialog;->ignoreDismiss:Z

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .prologue
    .line 189
    iget-boolean v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->ignoreDismiss:Z

    if-eqz v0, :cond_0

    .line 190
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->ignoreDismiss:Z

    .line 194
    :goto_0
    return-void

    .line 193
    :cond_0
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0
.end method

.method public show()V
    .locals 4

    .prologue
    .line 198
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 200
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog;->renameEdit:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/SaveAsDialog$5;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/SaveAsDialog$5;-><init>(Lcom/cerience/reader/app/SaveAsDialog;)V

    .line 207
    const-wide/16 v2, 0x64

    .line 201
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 209
    :cond_0
    return-void
.end method
