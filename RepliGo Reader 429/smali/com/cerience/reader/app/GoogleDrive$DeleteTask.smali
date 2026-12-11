.class Lcom/cerience/reader/app/GoogleDrive$DeleteTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/GoogleDrive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeleteTask"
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

.field private fileItems:[Lcom/cerience/reader/app/FileItem;

.field private intent:Landroid/content/Intent;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 359
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 360
    iput-object p2, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->ctx:Landroid/content/Context;

    .line 361
    iput-object p3, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 362
    iput-object p4, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 363
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 9
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const v8, 0x7f040038

    .line 378
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v7, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->ctx:Landroid/content/Context;

    invoke-static {v6, v7}, Lcom/cerience/reader/app/GoogleDrive;->access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v0

    .line 379
    .local v0, "drive":Lcom/google/api/services/drive/Drive;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v6, v6

    if-ge v4, v6, :cond_0

    iget v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    if-eqz v6, :cond_1

    .line 407
    .end local v0    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v4    # "i":I
    :cond_0
    :goto_1
    const/4 v6, 0x0

    return-object v6

    .line 380
    .restart local v0    # "drive":Lcom/google/api/services/drive/Drive;
    .restart local v4    # "i":I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v3, v6, v4

    .line 381
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v6

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/google/api/services/drive/Drive$Files;->trash(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$Trash;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/api/services/drive/Drive$Files$Trash;->execute()Ljava/lang/Object;

    .line 382
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v2

    .line 383
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 385
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 386
    invoke-static {v2}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 379
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 388
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 390
    invoke-static {v2}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 391
    .local v5, "metaFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 392
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_2

    .line 397
    .end local v0    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v4    # "i":I
    .end local v5    # "metaFile":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 398
    .local v1, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    const v6, 0x7f040033

    iput v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    .line 399
    invoke-virtual {v1}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->intent:Landroid/content/Intent;

    goto :goto_1

    .line 400
    .end local v1    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :catch_1
    move-exception v1

    .line 401
    .local v1, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    iput v8, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    .line 402
    invoke-virtual {v1}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V

    goto :goto_1

    .line 403
    .end local v1    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_2
    move-exception v1

    .line 404
    .local v1, "e":Ljava/io/IOException;
    iput v8, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    .line 405
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 412
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 413
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 414
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    if-nez v0, :cond_1

    .line 415
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 422
    :cond_0
    :goto_0
    return-void

    .line 416
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 417
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->intent:Landroid/content/Intent;

    iget v3, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 419
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->err:I

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 367
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    .line 368
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 369
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 370
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 371
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 372
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 373
    return-void
.end method
