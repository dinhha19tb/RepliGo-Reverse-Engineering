.class Lcom/cerience/reader/app/RenameDialog$2;
.super Ljava/lang/Object;
.source "RenameDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenameDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/OperationListener;Lcom/cerience/reader/app/FileItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenameDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenameDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenameDialog$2;->this$0:Lcom/cerience/reader/app/RenameDialog;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 65
    iget-object v1, p0, Lcom/cerience/reader/app/RenameDialog$2;->this$0:Lcom/cerience/reader/app/RenameDialog;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenameDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 66
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/cerience/reader/app/RenameDialog$2;->this$0:Lcom/cerience/reader/app/RenameDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/RenameDialog;->access$0(Lcom/cerience/reader/app/RenameDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 67
    return-void
.end method
