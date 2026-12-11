.class Lcom/cerience/reader/app/Box$RenameTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Box.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Box;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RenameTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private dlg:Landroid/app/ProgressDialog;

.field private err:I

.field private fileItem:Lcom/cerience/reader/app/FileItem;

.field private newPath:Ljava/lang/String;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Box;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p4, "newPath"    # Ljava/lang/String;
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 801
    iput-object p1, p0, Lcom/cerience/reader/app/Box$RenameTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 802
    iput-object p2, p0, Lcom/cerience/reader/app/Box$RenameTask;->ctx:Landroid/content/Context;

    .line 803
    iput-object p3, p0, Lcom/cerience/reader/app/Box$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 804
    iput-object p4, p0, Lcom/cerience/reader/app/Box$RenameTask;->newPath:Ljava/lang/String;

    .line 805
    iput-object p5, p0, Lcom/cerience/reader/app/Box$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 806
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$RenameTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 12
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const v11, 0x7f040033

    .line 821
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 822
    .local v2, "fileId":Ljava/lang/String;
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->newPath:Ljava/lang/String;

    iget-object v9, p0, Lcom/cerience/reader/app/Box$RenameTask;->newPath:Ljava/lang/String;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 825
    .local v4, "newName":Ljava/lang/String;
    :try_start_0
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 826
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->updateFolderInfoRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v5

    .line 827
    .local v5, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    const-string v8, "name"

    invoke-virtual {v5, v8, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 828
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v8}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v8

    invoke-virtual {v8}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFoldersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    move-result-object v8

    invoke-virtual {v8, v2, v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;->updateFolderInfo(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFolder;

    .line 836
    .end local v5    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :goto_0
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v6

    .line 837
    .local v6, "srcFile":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 838
    new-instance v0, Ljava/io/File;

    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->newPath:Ljava/lang/String;

    invoke-direct {v0, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 839
    .local v0, "dstFile":Ljava/io/File;
    invoke-virtual {v6, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 841
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 843
    invoke-static {v6}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v3

    .line 846
    .local v3, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {v6}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    .line 847
    .local v7, "srcMetaFile":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 850
    const-string v8, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 851
    invoke-static {v0, v3}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V

    .line 863
    .end local v0    # "dstFile":Ljava/io/File;
    .end local v3    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "srcFile":Ljava/io/File;
    .end local v7    # "srcMetaFile":Ljava/io/File;
    :cond_0
    :goto_1
    const/4 v8, 0x0

    return-object v8

    .line 830
    :cond_1
    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->updateFileRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;

    move-result-object v5

    .line 831
    .local v5, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    const-string v8, "name"

    invoke-virtual {v5, v8, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 832
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v8}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v8

    invoke-virtual {v8}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v8

    invoke-virtual {v8, v2, v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->updateFileInfo(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 854
    .end local v5    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    :catch_0
    move-exception v1

    .line 855
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    iput v11, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    .line 856
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V

    goto :goto_1

    .line 857
    .end local v1    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_1
    move-exception v1

    .line 858
    .local v1, "e":Ljava/lang/Exception;
    iget-object v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v8}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v8

    if-nez v8, :cond_2

    .line 859
    iput v11, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    .line 861
    :goto_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 860
    :cond_2
    const v8, 0x7f040038

    iput v8, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    goto :goto_2
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$RenameTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 868
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 869
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 870
    iget v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    if-nez v0, :cond_1

    .line 871
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v2, p0, Lcom/cerience/reader/app/Box$RenameTask;->newPath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 878
    :cond_0
    :goto_0
    return-void

    .line 872
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 873
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$RenameTask;->this$0:Lcom/cerience/reader/app/Box;

    iget v2, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 875
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Box$RenameTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 810
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$RenameTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    .line 811
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 812
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 813
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 814
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$RenameTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 815
    iget-object v0, p0, Lcom/cerience/reader/app/Box$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 816
    return-void
.end method
