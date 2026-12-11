.class Lcom/cerience/reader/app/GoogleDrive$RenameTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/GoogleDrive;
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

.field private intent:Landroid/content/Intent;

.field private newPath:Ljava/lang/String;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p4, "newPath"    # Ljava/lang/String;
    .param p5, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 913
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 914
    iput-object p2, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->ctx:Landroid/content/Context;

    .line 915
    iput-object p3, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 916
    iput-object p4, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->newPath:Ljava/lang/String;

    .line 917
    iput-object p5, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 918
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 12
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const v11, 0x7f040038

    .line 939
    :try_start_0
    iget-object v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->newPath:Ljava/lang/String;

    iget-object v9, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->newPath:Ljava/lang/String;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 940
    .local v5, "newTitle":Ljava/lang/String;
    new-instance v3, Lcom/google/api/services/drive/model/File;

    invoke-direct {v3}, Lcom/google/api/services/drive/model/File;-><init>()V

    .line 941
    .local v3, "file":Lcom/google/api/services/drive/model/File;
    invoke-virtual {v3, v5}, Lcom/google/api/services/drive/model/File;->setTitle(Ljava/lang/String;)Lcom/google/api/services/drive/model/File;

    .line 942
    iget-object v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v9, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->ctx:Landroid/content/Context;

    invoke-static {v8, v9}, Lcom/cerience/reader/app/GoogleDrive;->access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v0

    .line 943
    .local v0, "drive":Lcom/google/api/services/drive/Drive;
    invoke-virtual {v0}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v8

    iget-object v9, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9, v3}, Lcom/google/api/services/drive/Drive$Files;->patch(Ljava/lang/String;Lcom/google/api/services/drive/model/File;)Lcom/google/api/services/drive/Drive$Files$Patch;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/api/services/drive/Drive$Files$Patch;->execute()Ljava/lang/Object;

    .line 946
    iget-object v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v6

    .line 947
    .local v6, "srcFile":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 948
    new-instance v1, Ljava/io/File;

    iget-object v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->newPath:Ljava/lang/String;

    invoke-direct {v1, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 949
    .local v1, "dstFile":Ljava/io/File;
    invoke-virtual {v6, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 951
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 953
    invoke-static {v6}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v4

    .line 956
    .local v4, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {v6}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    .line 957
    .local v7, "srcMetaFile":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 960
    const-string v8, "lastAccessed"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 961
    invoke-static {v1, v4}, Lcom/cerience/reader/app/Cache;->storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 974
    .end local v0    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v1    # "dstFile":Ljava/io/File;
    .end local v3    # "file":Lcom/google/api/services/drive/model/File;
    .end local v4    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v5    # "newTitle":Ljava/lang/String;
    .end local v6    # "srcFile":Ljava/io/File;
    .end local v7    # "srcMetaFile":Ljava/io/File;
    :cond_0
    :goto_0
    const/4 v8, 0x0

    return-object v8

    .line 964
    :catch_0
    move-exception v2

    .line 965
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    const v8, 0x7f040033

    iput v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    .line 966
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v8

    iput-object v8, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->intent:Landroid/content/Intent;

    goto :goto_0

    .line 967
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :catch_1
    move-exception v2

    .line 968
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    iput v11, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    .line 969
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V

    goto :goto_0

    .line 970
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_2
    move-exception v2

    .line 971
    .local v2, "e":Ljava/io/IOException;
    iput v11, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    .line 972
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 979
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 980
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 981
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    if-nez v0, :cond_1

    .line 982
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->newPath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 989
    :cond_0
    :goto_0
    return-void

    .line 983
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 984
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->intent:Landroid/content/Intent;

    iget v3, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 986
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->err:I

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 922
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    .line 923
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 924
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 925
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 926
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 927
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$RenameTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 928
    return-void
.end method
