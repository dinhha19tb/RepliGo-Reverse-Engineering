.class Lcom/cerience/reader/app/Dropbox$RenameTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Dropbox;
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

.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p4, "newPath"    # Ljava/lang/String;
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 773
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 774
    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->ctx:Landroid/content/Context;

    .line 775
    iput-object p3, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 776
    iput-object p4, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->newPath:Ljava/lang/String;

    .line 777
    iput-object p5, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 778
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$RenameTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 10
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 793
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v6}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v6

    iget-object v7, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v8, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v9, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->newPath:Ljava/lang/String;

    invoke-virtual {v8, v9}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/dropbox/client2/DropboxAPI;->move(Ljava/lang/String;Ljava/lang/String;)Lcom/dropbox/client2/DropboxAPI$Entry;

    move-result-object v2

    .line 794
    .local v2, "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    if-eqz v2, :cond_0

    .line 796
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v4

    .line 797
    .local v4, "srcFile":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 798
    new-instance v0, Ljava/io/File;

    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->newPath:Ljava/lang/String;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 799
    .local v0, "dstFile":Ljava/io/File;
    invoke-virtual {v4, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 801
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 803
    invoke-static {v4}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v3

    .line 806
    .local v3, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {v4}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 807
    .local v5, "srcMetaFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 810
    const-string v6, "rev"

    iget-object v7, v2, Lcom/dropbox/client2/DropboxAPI$Entry;->rev:Ljava/lang/String;

    invoke-virtual {v3, v6, v7}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    const-string v6, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 812
    invoke-static {v0, v3}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_2

    .line 825
    .end local v0    # "dstFile":Ljava/io/File;
    .end local v2    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v3    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "srcFile":Ljava/io/File;
    .end local v5    # "srcMetaFile":Ljava/io/File;
    :cond_0
    :goto_0
    const/4 v6, 0x0

    return-object v6

    .line 816
    :catch_0
    move-exception v1

    .line 817
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxIOException;
    const v6, 0x7f040038

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    .line 818
    invoke-virtual {v1}, Lcom/dropbox/client2/exception/DropboxIOException;->printStackTrace()V

    goto :goto_0

    .line 819
    .end local v1    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    :catch_1
    move-exception v1

    .line 820
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    const v6, 0x7f040033

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    goto :goto_0

    .line 821
    .end local v1    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_2
    move-exception v1

    .line 822
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxException;
    const v6, 0x7f04004d

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    .line 823
    invoke-virtual {v1}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$RenameTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 830
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 831
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 832
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    if-nez v0, :cond_1

    .line 833
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->newPath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 840
    :cond_0
    :goto_0
    return-void

    .line 834
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 835
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 837
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 782
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    .line 783
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 784
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 785
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 786
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 787
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 788
    return-void
.end method
