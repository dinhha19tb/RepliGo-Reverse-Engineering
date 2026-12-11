.class Lcom/cerience/reader/app/SerialAsyncTask$3;
.super Ljava/util/concurrent/FutureTask;
.source "SerialAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/FutureTask",
        "<TResult;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SerialAsyncTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SerialAsyncTask;Ljava/util/concurrent/Callable;)V
    .locals 0

    .prologue
    .line 1
    .local p2, "$anonymous0":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TResult;>;"
    iput-object p1, p0, Lcom/cerience/reader/app/SerialAsyncTask$3;->this$0:Lcom/cerience/reader/app/SerialAsyncTask;

    .line 196
    invoke-direct {p0, p2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-void
.end method


# virtual methods
.method protected done()V
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 200
    const/4 v2, 0x0

    .line 203
    .local v2, "result":Ljava/lang/Object;, "TResult;"
    :try_start_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/SerialAsyncTask$3;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    move-result-object v2

    .line 219
    .end local v2    # "result":Ljava/lang/Object;, "TResult;"
    :goto_0
    invoke-static {}, Lcom/cerience/reader/app/SerialAsyncTask;->access$1()Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    move-result-object v4

    .line 220
    new-instance v5, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;

    iget-object v6, p0, Lcom/cerience/reader/app/SerialAsyncTask$3;->this$0:Lcom/cerience/reader/app/SerialAsyncTask;

    new-array v7, v9, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v2, v7, v8

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;-><init>(Lcom/cerience/reader/app/SerialAsyncTask;[Ljava/lang/Object;)V

    .line 219
    invoke-virtual {v4, v9, v5}, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 221
    .local v1, "message":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 222
    :goto_1
    return-void

    .line 204
    .end local v1    # "message":Landroid/os/Message;
    .restart local v2    # "result":Ljava/lang/Object;, "TResult;"
    :catch_0
    move-exception v0

    .line 205
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v4, "SerialAsyncTask"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 206
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_1
    move-exception v0

    .line 207
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "An error occured while executing doInBackground()"

    .line 208
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v6

    .line 207
    invoke-direct {v4, v5, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 209
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_2
    move-exception v0

    .line 210
    .local v0, "e":Ljava/util/concurrent/CancellationException;
    invoke-static {}, Lcom/cerience/reader/app/SerialAsyncTask;->access$1()Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    move-result-object v4

    const/4 v5, 0x3

    .line 211
    new-instance v6, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;

    iget-object v7, p0, Lcom/cerience/reader/app/SerialAsyncTask$3;->this$0:Lcom/cerience/reader/app/SerialAsyncTask;

    const/4 v8, 0x0

    invoke-direct {v6, v7, v8}, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;-><init>(Lcom/cerience/reader/app/SerialAsyncTask;[Ljava/lang/Object;)V

    .line 210
    invoke-virtual {v4, v5, v6}, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 212
    .restart local v1    # "message":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    .line 214
    .end local v0    # "e":Ljava/util/concurrent/CancellationException;
    .end local v1    # "message":Landroid/os/Message;
    :catch_3
    move-exception v3

    .line 215
    .local v3, "t":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "An error occured while executing doInBackground()"

    invoke-direct {v4, v5, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method
