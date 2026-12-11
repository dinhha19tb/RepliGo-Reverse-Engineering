.class Lcom/cerience/reader/app/GoToPageDialog$1;
.super Ljava/lang/Object;
.source "GoToPageDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoToPageDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/GoToPageDialog;

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoToPageDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    iput-object p3, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$context:Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 10
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 46
    const/4 v2, 0x0

    .line 48
    .local v2, "invalidPageNum":Z
    :try_start_0
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-static {v4}, Lcom/cerience/reader/app/GoToPageDialog;->access$0(Lcom/cerience/reader/app/GoToPageDialog;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-interface {v4}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 49
    .local v3, "newPageNum":I
    if-lt v3, v8, :cond_2

    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v4

    if-gt v3, v4, :cond_2

    .line 51
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v4

    if-eq v3, v4, :cond_0

    .line 52
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-virtual {v4}, Lcom/cerience/reader/app/GoToPageDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "input_method"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 53
    .local v1, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-static {v4}, Lcom/cerience/reader/app/GoToPageDialog;->access$0(Lcom/cerience/reader/app/GoToPageDialog;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 54
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-virtual {v4, v3, v5, v6, v7}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    .end local v1    # "imm":Landroid/view/inputmethod/InputMethodManager;
    .end local v3    # "newPageNum":I
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    .line 62
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-static {v4, v8}, Lcom/cerience/reader/app/GoToPageDialog;->access$1(Lcom/cerience/reader/app/GoToPageDialog;Z)V

    .line 63
    iget-object v4, p0, Lcom/cerience/reader/app/GoToPageDialog$1;->val$context:Landroid/content/Context;

    const v5, 0x7f040041

    invoke-static {v4, v5, v9}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 65
    :cond_1
    return-void

    .line 56
    .restart local v3    # "newPageNum":I
    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    .line 57
    .end local v3    # "newPageNum":I
    :catch_0
    move-exception v0

    .line 58
    .local v0, "e":Ljava/lang/NumberFormatException;
    const/4 v2, 0x1

    goto :goto_0
.end method
