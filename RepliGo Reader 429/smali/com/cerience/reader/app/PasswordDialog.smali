.class public Lcom/cerience/reader/app/PasswordDialog;
.super Landroid/app/AlertDialog;
.source "PasswordDialog.java"


# instance fields
.field private et:Landroid/widget/EditText;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 27
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 30
    .local v1, "res":Landroid/content/res/Resources;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 31
    .local v0, "inflator":Landroid/view/LayoutInflater;
    const v3, 0x7f03001d

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 32
    .local v2, "view":Landroid/view/View;
    const v3, 0x7f070043

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, p0, Lcom/cerience/reader/app/PasswordDialog;->et:Landroid/widget/EditText;

    .line 34
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/PasswordDialog;->setView(Landroid/view/View;)V

    .line 36
    const/4 v3, -0x1

    const v4, 0x7f0400cf

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 37
    new-instance v5, Lcom/cerience/reader/app/PasswordDialog$1;

    invoke-direct {v5, p0, p2}, Lcom/cerience/reader/app/PasswordDialog$1;-><init>(Lcom/cerience/reader/app/PasswordDialog;Lcom/cerience/reader/app/RenderView;)V

    .line 36
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/PasswordDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 43
    const/4 v3, -0x2

    const v4, 0x7f0400b4

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 44
    new-instance v5, Lcom/cerience/reader/app/PasswordDialog$2;

    invoke-direct {v5, p0, p2}, Lcom/cerience/reader/app/PasswordDialog$2;-><init>(Lcom/cerience/reader/app/PasswordDialog;Lcom/cerience/reader/app/RenderView;)V

    .line 43
    invoke-virtual {p0, v3, v4, v5}, Lcom/cerience/reader/app/PasswordDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 51
    iget-object v3, p0, Lcom/cerience/reader/app/PasswordDialog;->et:Landroid/widget/EditText;

    new-instance v4, Lcom/cerience/reader/app/PasswordDialog$3;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/PasswordDialog$3;-><init>(Lcom/cerience/reader/app/PasswordDialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 70
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/PasswordDialog;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/cerience/reader/app/PasswordDialog;->et:Landroid/widget/EditText;

    return-object v0
.end method


# virtual methods
.method public show()V
    .locals 4

    .prologue
    .line 74
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 76
    iget-object v0, p0, Lcom/cerience/reader/app/PasswordDialog;->et:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/cerience/reader/app/PasswordDialog;->et:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/PasswordDialog$4;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/PasswordDialog$4;-><init>(Lcom/cerience/reader/app/PasswordDialog;)V

    .line 83
    const-wide/16 v2, 0x64

    .line 77
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 85
    :cond_0
    return-void
.end method
