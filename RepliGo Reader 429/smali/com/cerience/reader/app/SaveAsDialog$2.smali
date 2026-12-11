.class Lcom/cerience/reader/app/SaveAsDialog$2;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    iput-object p3, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$context:Landroid/content/Context;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 14
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 88
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog;->access$2(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v9

    .line 89
    .local v9, "fileName":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 91
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".pdf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".pdf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 94
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    .line 96
    .local v4, "src":Ljava/io/File;
    :goto_0
    new-instance v5, Ljava/io/File;

    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog;->access$0(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    .local v5, "dst":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$3(Lcom/cerience/reader/app/SaveAsDialog;Z)V

    move-object v12, p1

    .line 101
    check-cast v12, Landroid/app/AlertDialog;

    .line 102
    .local v12, "saveAsDlg":Landroid/app/AlertDialog;
    invoke-static {v5}, Lcom/cerience/reader/app/Device;->isReadOnly(Ljava/io/File;)Z

    move-result v2

    .line 104
    .local v2, "readOnly":Z
    if-eqz v2, :cond_2

    .line 105
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f04004b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 107
    .local v11, "msg":Ljava/lang/String;
    :goto_1
    new-instance v6, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$context:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 108
    .local v6, "builder":Landroid/app/AlertDialog$Builder;
    const v0, 0x7f040025

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 109
    invoke-virtual {v6, v11}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 110
    const v13, 0x7f0400cf

    new-instance v0, Lcom/cerience/reader/app/SaveAsDialog$2$1;

    iget-object v3, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/SaveAsDialog$2$1;-><init>(Lcom/cerience/reader/app/SaveAsDialog$2;ZLcom/cerience/reader/app/RenderView;Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v6, v13, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 122
    const v0, 0x7f0400b4

    new-instance v1, Lcom/cerience/reader/app/SaveAsDialog$2$2;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/SaveAsDialog$2$2;-><init>(Lcom/cerience/reader/app/SaveAsDialog$2;)V

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 128
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    .line 129
    .local v7, "dlg":Landroid/app/AlertDialog;
    new-instance v0, Lcom/cerience/reader/app/SaveAsDialog$2$3;

    invoke-direct {v0, p0, v12}, Lcom/cerience/reader/app/SaveAsDialog$2$3;-><init>(Lcom/cerience/reader/app/SaveAsDialog$2;Landroid/app/AlertDialog;)V

    invoke-virtual {v7, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 137
    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 160
    .end local v2    # "readOnly":Z
    .end local v4    # "src":Ljava/io/File;
    .end local v5    # "dst":Ljava/io/File;
    .end local v6    # "builder":Landroid/app/AlertDialog$Builder;
    .end local v7    # "dlg":Landroid/app/AlertDialog;
    .end local v11    # "msg":Ljava/lang/String;
    .end local v12    # "saveAsDlg":Landroid/app/AlertDialog;
    :goto_2
    return-void

    .line 95
    :cond_1
    new-instance v4, Ljava/io/File;

    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .restart local v4    # "src":Ljava/io/File;
    goto :goto_0

    .line 106
    .restart local v2    # "readOnly":Z
    .restart local v5    # "dst":Ljava/io/File;
    .restart local v12    # "saveAsDlg":Landroid/app/AlertDialog;
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$context:Landroid/content/Context;

    const v1, 0x7f04002a

    const-string v3, "%1"

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v1, v3, v13}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .restart local v11    # "msg":Ljava/lang/String;
    goto :goto_1

    .line 139
    .end local v2    # "readOnly":Z
    .end local v11    # "msg":Ljava/lang/String;
    .end local v12    # "saveAsDlg":Landroid/app/AlertDialog;
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SaveAsDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/inputmethod/InputMethodManager;

    .line 140
    .local v10, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog;->access$2(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v10, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 142
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    .line 143
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v4, v5}, Lcom/cerience/reader/app/RenderView;->doSaveAs(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 144
    :catch_0
    move-exception v8

    .line 145
    .local v8, "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SaveAsDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f040045

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_2

    .line 150
    .end local v4    # "src":Ljava/io/File;
    .end local v5    # "dst":Ljava/io/File;
    .end local v8    # "e":Ljava/lang/Exception;
    .end local v10    # "imm":Landroid/view/inputmethod/InputMethodManager;
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$3(Lcom/cerience/reader/app/SaveAsDialog;Z)V

    .line 151
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->this$0:Lcom/cerience/reader/app/SaveAsDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SaveAsDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f04003f

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 154
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/cerience/reader/app/SaveAsDialog$2$4;

    iget-object v3, p0, Lcom/cerience/reader/app/SaveAsDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-direct {v1, p0, v3}, Lcom/cerience/reader/app/SaveAsDialog$2$4;-><init>(Lcom/cerience/reader/app/SaveAsDialog$2;Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2
.end method
