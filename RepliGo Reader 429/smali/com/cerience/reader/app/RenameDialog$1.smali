.class Lcom/cerience/reader/app/RenameDialog$1;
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

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;

.field private final synthetic val$operationListener:Lcom/cerience/reader/app/OperationListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenameDialog;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenameDialog$1;->this$0:Lcom/cerience/reader/app/RenameDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iput-object p4, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 41
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->this$0:Lcom/cerience/reader/app/RenameDialog;

    invoke-static {v3}, Lcom/cerience/reader/app/RenameDialog;->access$0(Lcom/cerience/reader/app/RenameDialog;)Landroid/widget/EditText;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 42
    .local v0, "newName":Ljava/lang/String;
    invoke-static {v0}, Lcom/cerience/reader/app/Device;->sanitizeFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 43
    .local v2, "sanitizedName":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 45
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->this$0:Lcom/cerience/reader/app/RenameDialog;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/cerience/reader/app/RenameDialog;->access$1(Lcom/cerience/reader/app/RenameDialog;Z)V

    .line 46
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$context:Landroid/content/Context;

    const v4, 0x7f04003f

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 59
    :goto_0
    return-void

    .line 49
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".pdf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 50
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ".pdf"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 52
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 53
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v4, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-interface {v3, v4, v0}, Lcom/cerience/reader/app/OperationListener;->onFileRename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    goto :goto_0

    .line 55
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FileItem;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 56
    .local v1, "newPath":Ljava/lang/String;
    iget-object v3, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v4, p0, Lcom/cerience/reader/app/RenameDialog$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-interface {v3, v4, v1}, Lcom/cerience/reader/app/OperationListener;->onFileRename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    goto :goto_0
.end method
