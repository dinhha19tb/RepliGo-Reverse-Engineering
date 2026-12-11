.class Lcom/cerience/reader/app/RenderView$4;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->closeDocWithSave(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$exit:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderView$4;->val$exit:Z

    .line 880
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/RenderView$4;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 880
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v7, 0x0

    .line 882
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v3, :cond_0

    .line 884
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/RenderScreen;

    iget-boolean v4, p0, Lcom/cerience/reader/app/RenderView$4;->val$exit:Z

    invoke-virtual {v3, v5, v4}, Lcom/cerience/reader/app/RenderScreen;->showSaveAs(ZZ)V

    .line 919
    :goto_0
    return-void

    .line 886
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 887
    .local v2, "file":Ljava/io/File;
    invoke-static {v2}, Lcom/cerience/reader/app/Device;->isReadOnly(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 890
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lcom/cerience/reader/app/RenderView;->saveModifiedAnnots(Ljava/lang/String;ZZ)V

    .line 892
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/app/SyncService;->syncFiles(Landroid/content/Context;)V

    .line 893
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-boolean v4, p0, Lcom/cerience/reader/app/RenderView$4;->val$exit:Z

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 894
    :catch_0
    move-exception v1

    .line 896
    .local v1, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f040045

    invoke-static {v3, v4, v7}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 900
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$4;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 901
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v3, 0x7f040025

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 902
    const v3, 0x7f04004b

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 903
    const v3, 0x7f0400cf

    new-instance v4, Lcom/cerience/reader/app/RenderView$4$1;

    iget-boolean v5, p0, Lcom/cerience/reader/app/RenderView$4;->val$exit:Z

    invoke-direct {v4, p0, v5}, Lcom/cerience/reader/app/RenderView$4$1;-><init>(Lcom/cerience/reader/app/RenderView$4;Z)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 908
    const v3, 0x7f0400b4

    new-instance v4, Lcom/cerience/reader/app/RenderView$4$2;

    iget-boolean v5, p0, Lcom/cerience/reader/app/RenderView$4;->val$exit:Z

    invoke-direct {v4, p0, v5}, Lcom/cerience/reader/app/RenderView$4$2;-><init>(Lcom/cerience/reader/app/RenderView$4;Z)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 916
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0
.end method
