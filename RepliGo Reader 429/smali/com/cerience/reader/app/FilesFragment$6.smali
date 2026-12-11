.class Lcom/cerience/reader/app/FilesFragment$6;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;

.field private final synthetic val$account:Lcom/cerience/reader/app/Account;

.field private final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/Account;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$6;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iput-object p2, p0, Lcom/cerience/reader/app/FilesFragment$6;->val$account:Lcom/cerience/reader/app/Account;

    iput-object p3, p0, Lcom/cerience/reader/app/FilesFragment$6;->val$intent:Landroid/content/Intent;

    .line 1004
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 1006
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$6;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment;->access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment$6;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment$6;->val$account:Lcom/cerience/reader/app/Account;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment$6;->val$intent:Landroid/content/Intent;

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$6;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/app/AccountManager;->startAuthentication(Landroid/app/Activity;Lcom/cerience/reader/app/Account;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1007
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$6;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f040045

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 1009
    :cond_0
    return-void
.end method
