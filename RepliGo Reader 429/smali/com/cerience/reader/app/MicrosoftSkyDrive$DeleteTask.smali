.class Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;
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

.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p4, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 253
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 254
    iput-object p2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->ctx:Landroid/content/Context;

    .line 255
    iput-object p3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 256
    iput-object p4, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 257
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 7
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 272
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-static {v6}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v0

    .line 273
    .local v0, "client":Lcom/microsoft/live/LiveConnectClient;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget-object v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v6, v6

    if-ge v4, v6, :cond_0

    iget v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    if-eqz v6, :cond_1

    .line 297
    .end local v0    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v4    # "i":I
    :cond_0
    :goto_1
    const/4 v6, 0x0

    return-object v6

    .line 274
    .restart local v0    # "client":Lcom/microsoft/live/LiveConnectClient;
    .restart local v4    # "i":I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v3, v6, v4

    .line 275
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/microsoft/live/LiveConnectClient;->delete(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    .line 276
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v2

    .line 277
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 279
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 280
    invoke-static {v2}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 273
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 282
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 284
    invoke-static {v2}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 285
    .local v5, "metaFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 286
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_2

    .line 291
    .end local v0    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v4    # "i":I
    .end local v5    # "metaFile":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 292
    .local v1, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    const v6, 0x7f040033

    iput v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    goto :goto_1

    .line 293
    .end local v1    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_1
    move-exception v1

    .line 294
    .local v1, "e":Ljava/lang/Exception;
    const v6, 0x7f040038

    iput v6, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    .line 295
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 302
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 303
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 304
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    if-nez v0, :cond_1

    .line 305
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 312
    :cond_0
    :goto_0
    return-void

    .line 306
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 307
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0

    .line 309
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 261
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    .line 262
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 263
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 264
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 265
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->ctx:Landroid/content/Context;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 266
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 267
    return-void
.end method
