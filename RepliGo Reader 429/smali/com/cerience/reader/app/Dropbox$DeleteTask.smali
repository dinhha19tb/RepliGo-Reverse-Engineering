.class Lcom/cerience/reader/app/Dropbox$DeleteTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Dropbox;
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

.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Dropbox;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 319
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 320
    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->ctx:Landroid/content/Context;

    .line 321
    iput-object p3, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 322
    iput-object p4, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 323
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$DeleteTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 8
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 338
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v6, v6

    if-ge v3, v6, :cond_0

    iget v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    if-eqz v6, :cond_1

    .line 366
    :cond_0
    :goto_1
    const/4 v6, 0x0

    return-object v6

    .line 339
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v2, v6, v3

    .line 340
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 341
    .local v5, "remotePath":Ljava/lang/String;
    iget-object v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v6}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/dropbox/client2/DropboxAPI;->delete(Ljava/lang/String;)V

    .line 342
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    .line 343
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 345
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 346
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 338
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 348
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 350
    invoke-static {v1}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 351
    .local v4, "metaFile":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 352
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_2

    .line 357
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v4    # "metaFile":Ljava/io/File;
    .end local v5    # "remotePath":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 358
    .local v0, "e":Lcom/dropbox/client2/exception/DropboxIOException;
    const v6, 0x7f040038

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    .line 359
    invoke-virtual {v0}, Lcom/dropbox/client2/exception/DropboxIOException;->printStackTrace()V

    goto :goto_1

    .line 360
    .end local v0    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    :catch_1
    move-exception v0

    .line 361
    .local v0, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    const v6, 0x7f040033

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    goto :goto_1

    .line 362
    .end local v0    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_2
    move-exception v0

    .line 363
    .local v0, "e":Lcom/dropbox/client2/exception/DropboxException;
    const v6, 0x7f040045

    iput v6, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    .line 364
    invoke-virtual {v0}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$DeleteTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 371
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 372
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 373
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    if-nez v0, :cond_1

    .line 374
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 381
    :cond_0
    :goto_0
    return-void

    .line 375
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 376
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 378
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 327
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    .line 328
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 329
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 330
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 331
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 332
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 333
    return-void
.end method
