.class Lcom/cerience/reader/app/SaveAsDialog$1;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SaveAsDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SaveAsDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$1;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SaveAsDialog$1;)Lcom/cerience/reader/app/SaveAsDialog;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$1;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 55
    new-instance v1, Lcom/cerience/reader/app/FilesFragment;

    invoke-direct {v1}, Lcom/cerience/reader/app/FilesFragment;-><init>()V

    .line 56
    .local v1, "filesFragment":Lcom/cerience/reader/app/FilesFragment;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 57
    .local v0, "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 58
    const-string v2, "arg_cur_dir"

    iget-object v3, p0, Lcom/cerience/reader/app/SaveAsDialog$1;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-static {v3}, Lcom/cerience/reader/app/SaveAsDialog;->access$0(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/FilesFragment;->setArguments(Landroid/os/Bundle;)V

    .line 60
    iget-object v2, p0, Lcom/cerience/reader/app/SaveAsDialog$1;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-static {v2}, Lcom/cerience/reader/app/SaveAsDialog;->access$1(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    const-string v3, "tag_select_folder_dialog"

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/FilesFragment;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    .line 61
    new-instance v2, Lcom/cerience/reader/app/SaveAsDialog$1$1;

    invoke-direct {v2, p0, v1}, Lcom/cerience/reader/app/SaveAsDialog$1$1;-><init>(Lcom/cerience/reader/app/SaveAsDialog$1;Lcom/cerience/reader/app/FilesFragment;)V

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FilesFragment;->setOnClickListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 73
    return-void
.end method
