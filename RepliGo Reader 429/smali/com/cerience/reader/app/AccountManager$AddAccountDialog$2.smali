.class Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;
.super Ljava/lang/Object;
.source "AccountManager.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AccountManager$AddAccountDialog;-><init>(Lcom/cerience/reader/app/AccountManager;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

.field private final synthetic val$activity:Landroid/app/Activity;

.field private final synthetic val$fileItems:[Lcom/cerience/reader/app/FileItem;

.field private final synthetic val$operationListener:Lcom/cerience/reader/app/OperationListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;[Lcom/cerience/reader/app/FileItem;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    iput-object p3, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v5, 0x7

    const/4 v4, 0x0

    .line 328
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v2, v2, p3

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getType()I

    move-result v2

    if-ne v2, v5, :cond_3

    .line 333
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x9

    if-ge v2, v3, :cond_1

    .line 334
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$activity:Landroid/app/Activity;

    const v3, 0x7f040050

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 352
    :cond_0
    :goto_0
    return-void

    .line 339
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->access$0(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/app/AccountManager;->getAccounts()Ljava/util/Vector;

    move-result-object v1

    .line 340
    .local v1, "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 347
    .end local v1    # "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->dismiss()V

    .line 348
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->access$0(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v3, v3, p3

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getType()I

    move-result v3

    invoke-static {v2, v3}, Lcom/cerience/reader/app/AccountManager;->access$0(Lcom/cerience/reader/app/AccountManager;I)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 349
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_0

    .line 350
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->access$0(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$activity:Landroid/app/Activity;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    invoke-virtual {v2, v3, v0, v4, v5}, Lcom/cerience/reader/app/AccountManager;->startAuthentication(Landroid/app/Activity;Lcom/cerience/reader/app/Account;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    goto :goto_0

    .line 340
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    .restart local v1    # "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 341
    .restart local v0    # "account":Lcom/cerience/reader/app/Account;
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getType()I

    move-result v3

    if-ne v3, v5, :cond_2

    .line 342
    iget-object v2, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;->val$activity:Landroid/app/Activity;

    const v3, 0x7f040051

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method
