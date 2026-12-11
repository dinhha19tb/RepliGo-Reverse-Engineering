.class Lcom/cerience/reader/app/GoToPageDialog$4;
.super Ljava/lang/Object;
.source "GoToPageDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoToPageDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/GoToPageDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoToPageDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoToPageDialog$4;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 108
    iget-object v1, p0, Lcom/cerience/reader/app/GoToPageDialog$4;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/GoToPageDialog;->access$0(Lcom/cerience/reader/app/GoToPageDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 109
    iget-object v1, p0, Lcom/cerience/reader/app/GoToPageDialog$4;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-virtual {v1}, Lcom/cerience/reader/app/GoToPageDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 110
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/cerience/reader/app/GoToPageDialog$4;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/GoToPageDialog;->access$0(Lcom/cerience/reader/app/GoToPageDialog;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 111
    return-void
.end method
