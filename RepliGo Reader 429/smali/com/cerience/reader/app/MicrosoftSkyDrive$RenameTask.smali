.class Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;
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

.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p4, "newPath"    # Ljava/lang/String;
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 756
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 757
    iput-object p2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->ctx:Landroid/content/Context;

    .line 758
    iput-object p3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 759
    iput-object p4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->newPath:Ljava/lang/String;

    .line 760
    iput-object p5, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 761
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 10
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 777
    :try_start_0
    iget-object v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->newPath:Ljava/lang/String;

    iget-object v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->newPath:Ljava/lang/String;

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 778
    .local v4, "newName":Ljava/lang/String;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 779
    .local v0, "body":Lorg/json/JSONObject;
    const-string v7, "name"

    invoke-virtual {v0, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 780
    iget-object v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-static {v7}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v7

    iget-object v8, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8, v0}, Lcom/microsoft/live/LiveConnectClient;->put(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation;

    .line 783
    iget-object v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v5

    .line 784
    .local v5, "srcFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 785
    new-instance v1, Ljava/io/File;

    iget-object v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->newPath:Ljava/lang/String;

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 786
    .local v1, "dstFile":Ljava/io/File;
    invoke-virtual {v5, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 788
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 790
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v3

    .line 793
    .local v3, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {v5}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 794
    .local v6, "srcMetaFile":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 797
    const-string v7, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 798
    invoke-static {v1, v3}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 807
    .end local v0    # "body":Lorg/json/JSONObject;
    .end local v1    # "dstFile":Ljava/io/File;
    .end local v3    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "newName":Ljava/lang/String;
    .end local v5    # "srcFile":Ljava/io/File;
    .end local v6    # "srcMetaFile":Ljava/io/File;
    :cond_0
    :goto_0
    const/4 v7, 0x0

    return-object v7

    .line 801
    :catch_0
    move-exception v2

    .line 802
    .local v2, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    const v7, 0x7f040033

    iput v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    goto :goto_0

    .line 803
    .end local v2    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_1
    move-exception v2

    .line 804
    .local v2, "e":Ljava/lang/Exception;
    const v7, 0x7f040038

    iput v7, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    .line 805
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 812
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 813
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 814
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    if-nez v0, :cond_1

    .line 815
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->newPath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 822
    :cond_0
    :goto_0
    return-void

    .line 816
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 817
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 819
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 765
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    .line 766
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 767
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 768
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 769
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 770
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 771
    return-void
.end method
