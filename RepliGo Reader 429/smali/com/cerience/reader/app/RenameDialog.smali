.class public Lcom/cerience/reader/app/RenameDialog;
.super Landroid/app/AlertDialog;
.source "RenameDialog.java"


# instance fields
.field private et:Landroid/widget/EditText;

.field private ignoreDismiss:Z


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/OperationListener;Lcom/cerience/reader/app/FileItem;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "operationListener"    # Lcom/cerience/reader/app/OperationListener;
    .param p3, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 24
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 27
    .local v1, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 28
    .local v0, "inflator":Landroid/view/LayoutInflater;
    const v3, 0x7f030021

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 29
    .local v2, "view":Landroid/view/View;
    const v3, 0x7f070050

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    .line 30
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    invoke-virtual {p3, p1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 31
    invoke-virtual {p3}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 32
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    const/4 v4, 0x0

    invoke-virtual {p3, p1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/EditText;->setSelection(II)V

    .line 36
    :goto_0
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/RenameDialog;->setView(Landroid/view/View;)V

    .line 38
    const/4 v3, -0x1

    const v4, 0x7f0400cf

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 39
    new-instance v5, Lcom/cerience/reader/app/RenameDialog$1;

    invoke-direct {v5, p0, p1, p3, p2}, Lcom/cerience/reader/app/RenameDialog$1;-><init>(Lcom/cerience/reader/app/RenameDialog;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 38
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/RenameDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 62
    const/4 v3, -0x2

    const v4, 0x7f0400b4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 63
    new-instance v5, Lcom/cerience/reader/app/RenameDialog$2;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/RenameDialog$2;-><init>(Lcom/cerience/reader/app/RenameDialog;)V

    .line 62
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/RenameDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 71
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    new-instance v4, Lcom/cerience/reader/app/RenameDialog$3;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/RenameDialog$3;-><init>(Lcom/cerience/reader/app/RenameDialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 84
    return-void

    .line 34
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->selectAll()V

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/RenameDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/RenameDialog;Z)V
    .locals 0

    .prologue
    .line 19
    iput-boolean p1, p0, Lcom/cerience/reader/app/RenameDialog;->ignoreDismiss:Z

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .prologue
    .line 88
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenameDialog;->ignoreDismiss:Z

    if-eqz v0, :cond_0

    .line 89
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/RenameDialog;->ignoreDismiss:Z

    .line 93
    :goto_0
    return-void

    .line 92
    :cond_0
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0
.end method

.method public show()V
    .locals 4

    .prologue
    .line 97
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 99
    iget-object v0, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/RenameDialog;->et:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/RenameDialog$4;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/RenameDialog$4;-><init>(Lcom/cerience/reader/app/RenameDialog;)V

    .line 106
    const-wide/16 v2, 0x64

    .line 100
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 108
    :cond_0
    return-void
.end method
