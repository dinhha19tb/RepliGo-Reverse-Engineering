.class Lcom/cerience/reader/app/Utils$11;
.super Ljava/lang/Object;
.source "Utils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Utils;->showRegisterDlg(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$ctx:Landroid/content/Context;

.field private final synthetic val$email:Landroid/widget/EditText;

.field private final synthetic val$firstName:Landroid/widget/EditText;

.field private final synthetic val$lastName:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Utils$11;->val$firstName:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/cerience/reader/app/Utils$11;->val$lastName:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/cerience/reader/app/Utils$11;->val$email:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/cerience/reader/app/Utils$11;->val$ctx:Landroid/content/Context;

    .line 673
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 675
    iget-object v1, p0, Lcom/cerience/reader/app/Utils$11;->val$firstName:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 676
    iget-object v1, p0, Lcom/cerience/reader/app/Utils$11;->val$lastName:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 677
    iget-object v1, p0, Lcom/cerience/reader/app/Utils$11;->val$email:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 678
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/Utils$11;->val$ctx:Landroid/content/Context;

    const v2, 0x7f040037

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 684
    :goto_0
    return-void

    .line 680
    :cond_1
    new-instance v0, Lcom/cerience/reader/app/ServiceRequest;

    invoke-direct {v0}, Lcom/cerience/reader/app/ServiceRequest;-><init>()V

    .line 681
    .local v0, "sr":Lcom/cerience/reader/app/ServiceRequest;
    iget-object v1, p0, Lcom/cerience/reader/app/Utils$11;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/cerience/reader/app/Utils$11;->val$firstName:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    .line 682
    iget-object v3, p0, Lcom/cerience/reader/app/Utils$11;->val$lastName:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/Utils$11;->val$email:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-interface {v4}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v4

    .line 681
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/app/ServiceRequest;->register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
