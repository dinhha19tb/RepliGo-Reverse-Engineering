.class public Lcom/cerience/reader/app/GoToPageDialog;
.super Landroid/app/AlertDialog;
.source "GoToPageDialog.java"


# instance fields
.field private et:Landroid/widget/EditText;

.field private ignoreDismiss:Z


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 32
    .local v1, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 33
    .local v0, "inflator":Landroid/view/LayoutInflater;
    const v4, 0x7f030019

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 34
    .local v3, "view":Landroid/view/View;
    const v4, 0x7f070035

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 35
    .local v2, "tv":Landroid/widget/TextView;
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "%1"

    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    const v4, 0x7f070036

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    .line 37
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->selectAll()V

    .line 39
    const v4, 0x7f04006a

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/GoToPageDialog;->setTitle(I)V

    .line 40
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/GoToPageDialog;->setView(Landroid/view/View;)V

    .line 41
    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/GoToPageDialog;->setIcon(I)V

    .line 43
    const/4 v4, -0x1

    const v5, 0x7f0400cf

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 44
    new-instance v6, Lcom/cerience/reader/app/GoToPageDialog$1;

    invoke-direct {v6, p0, p2, p1}, Lcom/cerience/reader/app/GoToPageDialog$1;-><init>(Lcom/cerience/reader/app/GoToPageDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V

    .line 43
    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/GoToPageDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 68
    const/4 v4, -0x2

    const v5, 0x7f0400b4

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 69
    new-instance v6, Lcom/cerience/reader/app/GoToPageDialog$2;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/GoToPageDialog$2;-><init>(Lcom/cerience/reader/app/GoToPageDialog;)V

    .line 68
    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/GoToPageDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 77
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    new-instance v5, Lcom/cerience/reader/app/GoToPageDialog$3;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/GoToPageDialog$3;-><init>(Lcom/cerience/reader/app/GoToPageDialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 90
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/GoToPageDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/GoToPageDialog;Z)V
    .locals 0

    .prologue
    .line 26
    iput-boolean p1, p0, Lcom/cerience/reader/app/GoToPageDialog;->ignoreDismiss:Z

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .prologue
    .line 94
    iget-boolean v0, p0, Lcom/cerience/reader/app/GoToPageDialog;->ignoreDismiss:Z

    if-eqz v0, :cond_0

    .line 95
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/GoToPageDialog;->ignoreDismiss:Z

    .line 99
    :goto_0
    return-void

    .line 98
    :cond_0
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0
.end method

.method public show()V
    .locals 4

    .prologue
    .line 103
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 105
    iget-object v0, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/cerience/reader/app/GoToPageDialog;->et:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/GoToPageDialog$4;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/GoToPageDialog$4;-><init>(Lcom/cerience/reader/app/GoToPageDialog;)V

    .line 112
    const-wide/16 v2, 0x64

    .line 106
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 114
    :cond_0
    return-void
.end method
