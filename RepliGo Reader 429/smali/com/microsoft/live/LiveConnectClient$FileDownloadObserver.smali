.class Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;
.super Landroid/os/AsyncTask;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/ApiRequestAsync$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FileDownloadObserver"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/io/InputStream;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Runnable;",
        ">;",
        "Lcom/microsoft/live/ApiRequestAsync$Observer",
        "<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final file:Ljava/io/File;

.field private final listener:Lcom/microsoft/live/LiveDownloadOperationListener;

.field private final operation:Lcom/microsoft/live/LiveDownloadOperation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 126
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveDownloadOperation;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/io/File;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;
    .param p2, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;
    .param p3, "file"    # Ljava/io/File;

    .prologue
    .line 145
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 148
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 149
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 150
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    if-nez p3, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 152
    :cond_2
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    .line 153
    iput-object p2, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    .line 154
    iput-object p3, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->file:Ljava/io/File;

    .line 155
    return-void
.end method

.method static synthetic access$4(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperationListener;
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    return-object v0
.end method

.method static synthetic access$5(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 1

    .prologue
    .line 143
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->doInBackground([Ljava/io/InputStream;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/io/InputStream;)Ljava/lang/Runnable;
    .locals 11
    .param p1, "params"    # [Ljava/io/InputStream;

    .prologue
    const/4 v8, 0x0

    .line 159
    aget-object v5, p1, v8

    .line 161
    .local v5, "is":Ljava/io/InputStream;
    invoke-static {}, Lcom/microsoft/live/LiveConnectClient;->access$0()I

    move-result v8

    new-array v0, v8, [B

    .line 165
    .local v0, "buffer":[B
    :try_start_0
    new-instance v6, Ljava/io/BufferedOutputStream;

    new-instance v8, Ljava/io/FileOutputStream;

    iget-object v9, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->file:Ljava/io/File;

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v8}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    .local v6, "out":Ljava/io/OutputStream;
    :try_start_1
    iget-object v8, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-virtual {v8}, Lcom/microsoft/live/LiveDownloadOperation;->getContentLength()I

    move-result v7

    .line 174
    .local v7, "totalBytes":I
    move v2, v7

    .line 177
    .local v2, "bytesRemaining":I
    :goto_0
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v1

    .local v1, "bytesRead":I
    const/4 v8, -0x1

    if-ne v1, v8, :cond_0

    .line 188
    invoke-static {v6}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    .line 189
    invoke-static {v5}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    .line 192
    new-instance v8, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;

    invoke-direct {v8, p0}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$1;-><init>(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;)V

    .end local v1    # "bytesRead":I
    .end local v2    # "bytesRemaining":I
    .end local v6    # "out":Ljava/io/OutputStream;
    .end local v7    # "totalBytes":I
    :goto_1
    return-object v8

    .line 166
    :catch_0
    move-exception v3

    .line 168
    .local v3, "e":Ljava/io/FileNotFoundException;
    new-instance v4, Lcom/microsoft/live/LiveOperationException;

    const-string v8, "An error occured on the client during the operation."

    invoke-direct {v4, v8, v3}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    .local v4, "exception":Lcom/microsoft/live/LiveOperationException;
    new-instance v8, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;

    invoke-direct {v8, p0, v4}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;-><init>(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;Lcom/microsoft/live/LiveOperationException;)V

    goto :goto_1

    .line 178
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    .end local v4    # "exception":Lcom/microsoft/live/LiveOperationException;
    .restart local v1    # "bytesRead":I
    .restart local v2    # "bytesRemaining":I
    .restart local v6    # "out":Ljava/io/OutputStream;
    .restart local v7    # "totalBytes":I
    :cond_0
    const/4 v8, 0x0

    :try_start_2
    invoke-virtual {v6, v0, v8, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 180
    sub-int/2addr v2, v1

    .line 181
    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Integer;

    const/4 v9, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-virtual {p0, v8}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->publishProgress([Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 183
    .end local v1    # "bytesRead":I
    .end local v2    # "bytesRemaining":I
    .end local v7    # "totalBytes":I
    :catch_1
    move-exception v3

    .line 185
    .local v3, "e":Ljava/io/IOException;
    :try_start_3
    new-instance v4, Lcom/microsoft/live/LiveOperationException;

    const-string v8, "An error occured on the client during the operation."

    invoke-direct {v4, v8, v3}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 186
    .restart local v4    # "exception":Lcom/microsoft/live/LiveOperationException;
    new-instance v8, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;

    invoke-direct {v8, p0, v4}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver$OnErrorRunnable;-><init>(Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;Lcom/microsoft/live/LiveOperationException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 188
    invoke-static {v6}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    .line 189
    invoke-static {v5}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    goto :goto_1

    .line 187
    .end local v3    # "e":Ljava/io/IOException;
    .end local v4    # "exception":Lcom/microsoft/live/LiveOperationException;
    :catchall_0
    move-exception v8

    .line 188
    invoke-static {v6}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    .line 189
    invoke-static {v5}, Lcom/microsoft/live/LiveConnectClient;->access$1(Ljava/io/Closeable;)V

    .line 190
    throw v8
.end method

.method public onComplete(Ljava/io/InputStream;)V
    .locals 2
    .param p1, "result"    # Ljava/io/InputStream;

    .prologue
    .line 219
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/io/InputStream;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 220
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->onComplete(Ljava/io/InputStream;)V

    return-void
.end method

.method public onError(Lcom/microsoft/live/LiveOperationException;)V
    .locals 2
    .param p1, "e"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 224
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-interface {v0, p1, v1}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadFailed(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveDownloadOperation;)V

    .line 225
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->onPostExecute(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "result"    # Ljava/lang/Runnable;

    .prologue
    .line 202
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 203
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 4
    .param p1, "values"    # [Ljava/lang/Integer;

    .prologue
    .line 207
    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 208
    .local v1, "totalBytes":I
    const/4 v2, 0x1

    aget-object v2, p1, v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 210
    .local v0, "bytesRemaining":I
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    if-gez v1, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 211
    :cond_0
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v2, :cond_1

    if-gez v0, :cond_1

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 212
    :cond_1
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->$assertionsDisabled:Z

    if-nez v2, :cond_2

    if-ge v1, v0, :cond_2

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 214
    :cond_2
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->listener:Lcom/microsoft/live/LiveDownloadOperationListener;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-interface {v2, v1, v0, v3}, Lcom/microsoft/live/LiveDownloadOperationListener;->onDownloadProgress(IILcom/microsoft/live/LiveDownloadOperation;)V

    .line 215
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
