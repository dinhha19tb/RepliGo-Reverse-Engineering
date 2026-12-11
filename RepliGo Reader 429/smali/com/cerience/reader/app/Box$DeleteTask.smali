.class Lcom/cerience/reader/app/Box$DeleteTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Box.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Box;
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

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Box;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Box;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 311
    iput-object p1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 312
    iput-object p2, p0, Lcom/cerience/reader/app/Box$DeleteTask;->ctx:Landroid/content/Context;

    .line 313
    iput-object p3, p0, Lcom/cerience/reader/app/Box$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 314
    iput-object p4, p0, Lcom/cerience/reader/app/Box$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 315
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$DeleteTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 11
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const/4 v10, 0x0

    const v9, 0x7f040033

    .line 330
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    :try_start_0
    iget-object v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v7, v7

    if-ge v4, v7, :cond_0

    iget v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    if-eqz v7, :cond_1

    .line 361
    :cond_0
    :goto_1
    return-object v10

    .line 331
    :cond_1
    iget-object v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v3, v7, v4

    .line 332
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    .line 333
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 334
    .local v2, "fileId":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 335
    const/4 v7, 0x1

    invoke-static {v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->deleteFolderRequestObject(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v6

    .line 336
    .local v6, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    iget-object v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v7}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v7

    invoke-virtual {v7}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFoldersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    move-result-object v7

    invoke-virtual {v7, v2, v6}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;->deleteFolder(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)V

    .line 337
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 338
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 330
    .end local v6    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 341
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v7}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v7

    invoke-virtual {v7}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v2, v8}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->deleteFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V

    .line 342
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 343
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 345
    invoke-static {v1}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 346
    .local v5, "metaFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 347
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_2

    .line 352
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "fileId":Ljava/lang/String;
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v5    # "metaFile":Ljava/io/File;
    :catch_0
    move-exception v0

    .line 353
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    iput v9, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    .line 354
    invoke-virtual {v0}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V

    goto :goto_1

    .line 355
    .end local v0    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_1
    move-exception v0

    .line 356
    .local v0, "e":Ljava/lang/Exception;
    iget-object v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v7}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v7

    if-nez v7, :cond_4

    .line 357
    iput v9, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    .line 359
    :goto_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 358
    :cond_4
    const v7, 0x7f040038

    iput v7, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    goto :goto_3
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$DeleteTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 366
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 367
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 368
    iget v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    if-nez v0, :cond_1

    .line 369
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 376
    :cond_0
    :goto_0
    return-void

    .line 370
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 371
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->this$0:Lcom/cerience/reader/app/Box;

    iget v2, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 373
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 319
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    .line 320
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 321
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 322
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 323
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$DeleteTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 324
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 325
    return-void
.end method
