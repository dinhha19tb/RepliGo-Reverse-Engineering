.class public Lcom/cerience/reader/app/AddBookmarkDialog;
.super Landroid/app/AlertDialog;
.source "AddBookmarkDialog.java"


# instance fields
.field private et:Landroid/widget/EditText;

.field private ignoreDismiss:Z


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 33
    .local v1, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 34
    .local v0, "inflator":Landroid/view/LayoutInflater;
    const v3, 0x7f03000e

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 35
    .local v2, "view":Landroid/view/View;
    const v3, 0x7f070024

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    .line 36
    iget-object v3, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    const v4, 0x7f0400d4

    const-string v5, "%1"

    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v4, v5, v6}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object v3, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->selectAll()V

    .line 38
    const v3, 0x7f040059

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/AddBookmarkDialog;->setTitle(I)V

    .line 39
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/AddBookmarkDialog;->setView(Landroid/view/View;)V

    .line 40
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/AddBookmarkDialog;->setIcon(I)V

    .line 42
    const/4 v3, -0x1

    const v4, 0x7f0400cf

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 43
    new-instance v5, Lcom/cerience/reader/app/AddBookmarkDialog$1;

    invoke-direct {v5, p0, p2, p1}, Lcom/cerience/reader/app/AddBookmarkDialog$1;-><init>(Lcom/cerience/reader/app/AddBookmarkDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V

    .line 42
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/AddBookmarkDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 77
    const/4 v3, -0x2

    const v4, 0x7f0400b4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 78
    new-instance v5, Lcom/cerience/reader/app/AddBookmarkDialog$2;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/AddBookmarkDialog$2;-><init>(Lcom/cerience/reader/app/AddBookmarkDialog;)V

    .line 77
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/AddBookmarkDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 86
    iget-object v3, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    new-instance v4, Lcom/cerience/reader/app/AddBookmarkDialog$3;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/AddBookmarkDialog$3;-><init>(Lcom/cerience/reader/app/AddBookmarkDialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 99
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AddBookmarkDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/AddBookmarkDialog;Z)V
    .locals 0

    .prologue
    .line 27
    iput-boolean p1, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->ignoreDismiss:Z

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .prologue
    .line 103
    iget-boolean v0, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->ignoreDismiss:Z

    if-eqz v0, :cond_0

    .line 104
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->ignoreDismiss:Z

    .line 108
    :goto_0
    return-void

    .line 107
    :cond_0
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0
.end method

.method public show()V
    .locals 4

    .prologue
    .line 112
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 114
    iget-object v0, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/cerience/reader/app/AddBookmarkDialog;->et:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/AddBookmarkDialog$4;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/AddBookmarkDialog$4;-><init>(Lcom/cerience/reader/app/AddBookmarkDialog;)V

    .line 121
    const-wide/16 v2, 0x64

    .line 115
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 123
    :cond_0
    return-void
.end method
