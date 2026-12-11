.class Lcom/cerience/reader/app/Device$DeleteTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Device;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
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


# direct methods
.method public constructor <init>(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 266
    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 268
    iput-object p1, p0, Lcom/cerience/reader/app/Device$DeleteTask;->ctx:Landroid/content/Context;

    .line 269
    iput-object p2, p0, Lcom/cerience/reader/app/Device$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 270
    iput-object p3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 271
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Device$DeleteTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 5
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const v4, 0x7f040045

    .line 285
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget v3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I

    if-eqz v3, :cond_1

    .line 303
    :cond_0
    const/4 v3, 0x0

    return-object v3

    .line 286
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    .line 288
    .local v1, "file":Ljava/io/File;
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 289
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 290
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_2

    .line 291
    const v3, 0x7f040045

    iput v3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I

    .line 285
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 293
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 294
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 295
    const v3, 0x7f040045

    iput v3, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 299
    :catch_0
    move-exception v0

    .line 300
    .local v0, "e":Ljava/lang/Throwable;
    iput v4, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Device$DeleteTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 308
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 309
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 310
    iget v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I

    if-nez v0, :cond_1

    .line 311
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Device$DeleteTask;->fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 316
    :cond_0
    :goto_0
    return-void

    .line 313
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/Device$DeleteTask;->err:I

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 275
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Device$DeleteTask;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    .line 276
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 277
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 278
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 279
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Device$DeleteTask;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/cerience/reader/app/Device$DeleteTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 281
    return-void
.end method
