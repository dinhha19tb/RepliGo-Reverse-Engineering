.class Lcom/cerience/reader/app/SaveAsDialog$1$1;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SaveAsDialog$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/SaveAsDialog$1;

.field private final synthetic val$filesFragment:Lcom/cerience/reader/app/FilesFragment;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog$1;Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$1$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$1;

    iput-object p2, p0, Lcom/cerience/reader/app/SaveAsDialog$1$1;->val$filesFragment:Lcom/cerience/reader/app/FilesFragment;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 64
    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 65
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$1$1;->val$filesFragment:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FilesFragment;->getCurDir()Ljava/lang/String;

    move-result-object v0

    .line 66
    .local v0, "dir":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 67
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$1$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$1;

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog$1;->access$0(Lcom/cerience/reader/app/SaveAsDialog$1;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$0(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$1$1;->this$1:Lcom/cerience/reader/app/SaveAsDialog$1;

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog$1;->access$0(Lcom/cerience/reader/app/SaveAsDialog$1;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$0(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Button;->requestFocus()Z

    .line 71
    .end local v0    # "dir":Ljava/lang/String;
    :cond_0
    return-void
.end method
