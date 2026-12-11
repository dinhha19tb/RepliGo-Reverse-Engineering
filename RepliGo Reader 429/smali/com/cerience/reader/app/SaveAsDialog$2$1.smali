.class Lcom/cerience/reader/app/SaveAsDialog$2$1;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SaveAsDialog$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

.field private final synthetic val$dst:Ljava/io/File;

.field private final synthetic val$readOnly:Z

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$src:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog$2;ZLcom/cerience/reader/app/RenderView;Ljava/io/File;Ljava/io/File;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    iput-boolean p2, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$readOnly:Z

    iput-object p3, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    iput-object p4, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$src:Ljava/io/File;

    iput-object p5, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$dst:Ljava/io/File;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 112
    iget-boolean v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$readOnly:Z

    if-eqz v1, :cond_0

    .line 114
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog$2;->access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/app/SaveAsDialog;->access$3(Lcom/cerience/reader/app/SaveAsDialog;Z)V

    .line 120
    :goto_0
    return-void

    .line 116
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog$2;->access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/SaveAsDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 117
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog$2;->access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$2(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 118
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$src:Ljava/io/File;

    iget-object v3, p0, Lcom/cerience/reader/app/SaveAsDialog$2$1;->val$dst:Ljava/io/File;

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->doSaveAs(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0
.end method
