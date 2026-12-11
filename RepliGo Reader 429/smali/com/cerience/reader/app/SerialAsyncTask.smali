.class public abstract Lcom/cerience/reader/app/SerialAsyncTask;
.super Ljava/lang/Object;
.source "SerialAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;,
        Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;,
        Lcom/cerience/reader/app/SerialAsyncTask$Status;,
        Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Params:",
        "Ljava/lang/Object;",
        "Progress:",
        "Ljava/lang/Object;",
        "Result:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$cerience$reader$app$SerialAsyncTask$Status:[I = null

.field private static final CORE_POOL_SIZE:I = 0x1

.field private static final KEEP_ALIVE:I = 0xa

.field private static final LOG_TAG:Ljava/lang/String; = "SerialAsyncTask"

.field private static final MAXIMUM_POOL_SIZE:I = 0xa

.field private static final MESSAGE_POST_CANCEL:I = 0x3

.field private static final MESSAGE_POST_PROGRESS:I = 0x2

.field private static final MESSAGE_POST_RESULT:I = 0x1

.field private static final sExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final sHandler:Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

.field private static final sThreadFactory:Ljava/util/concurrent/ThreadFactory;

.field private static final sWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mFuture:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask",
            "<TResult;>;"
        }
    .end annotation
.end field

.field private volatile mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

.field private final mWorker:Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable",
            "<TParams;TResult;>;"
        }
    .end annotation
.end field


# direct methods
.method static synthetic $SWITCH_TABLE$com$cerience$reader$app$SerialAsyncTask$Status()[I
    .locals 3

    .prologue
    .line 134
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->$SWITCH_TABLE$com$cerience$reader$app$SerialAsyncTask$Status:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/cerience/reader/app/SerialAsyncTask$Status;->values()[Lcom/cerience/reader/app/SerialAsyncTask$Status;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->FINISHED:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->RUNNING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->$SWITCH_TABLE$com$cerience$reader$app$SerialAsyncTask$Status:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/16 v2, 0xa

    .line 142
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    .line 141
    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sWorkQueue:Ljava/util/concurrent/BlockingQueue;

    .line 144
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$1;

    invoke-direct {v0}, Lcom/cerience/reader/app/SerialAsyncTask$1;-><init>()V

    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 152
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    .line 153
    const-wide/16 v3, 0xa

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v6, Lcom/cerience/reader/app/SerialAsyncTask;->sWorkQueue:Ljava/util/concurrent/BlockingQueue;

    sget-object v7, Lcom/cerience/reader/app/SerialAsyncTask;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 152
    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 159
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;-><init>(Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;)V

    sput-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sHandler:Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 188
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    iput-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 189
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$2;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/SerialAsyncTask$2;-><init>(Lcom/cerience/reader/app/SerialAsyncTask;)V

    iput-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mWorker:Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;

    .line 196
    new-instance v0, Lcom/cerience/reader/app/SerialAsyncTask$3;

    iget-object v1, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mWorker:Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/app/SerialAsyncTask$3;-><init>(Lcom/cerience/reader/app/SerialAsyncTask;Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    .line 224
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SerialAsyncTask;Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 422
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/SerialAsyncTask;->finish(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1()Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;
    .locals 1

    .prologue
    .line 159
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sHandler:Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    return-object v0
.end method

.method private finish(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .prologue
    .line 423
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    .local p1, "result":Ljava/lang/Object;, "TResult;"
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/SerialAsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 424
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->FINISHED:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    iput-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 425
    return-void
.end method


# virtual methods
.method public final cancel(Z)Z
    .locals 1
    .param p1, "mayInterruptIfRunning"    # Z

    .prologue
    .line 332
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result v0

    return v0
.end method

.method protected varargs abstract doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TParams;)TResult;"
        }
    .end annotation
.end method

.method public final varargs execute([Ljava/lang/Object;)Lcom/cerience/reader/app/SerialAsyncTask;
    .locals 2
    .param p1, "params"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TParams;)",
            "Lcom/cerience/reader/app/SerialAsyncTask",
            "<TParams;TProgress;TResult;>;"
        }
    .end annotation

    .prologue
    .line 384
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    sget-object v1, Lcom/cerience/reader/app/SerialAsyncTask$Status;->PENDING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    if-eq v0, v1, :cond_0

    .line 385
    invoke-static {}, Lcom/cerience/reader/app/SerialAsyncTask;->$SWITCH_TABLE$com$cerience$reader$app$SerialAsyncTask$Status()[I

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SerialAsyncTask$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 396
    :cond_0
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask$Status;->RUNNING:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    iput-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    .line 398
    invoke-virtual {p0}, Lcom/cerience/reader/app/SerialAsyncTask;->onPreExecute()V

    .line 400
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mWorker:Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;

    iput-object p1, v0, Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;->mParams:[Ljava/lang/Object;

    .line 401
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v1, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 403
    return-object p0

    .line 387
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot execute task: the task is already running."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 390
    :pswitch_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot execute task: the task has already been executed (a task can be executed only once)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 385
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    .prologue
    .line 347
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 1
    .param p1, "timeout"    # J
    .param p3, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .prologue
    .line 367
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getStatus()Lcom/cerience/reader/app/SerialAsyncTask$Status;
    .locals 1

    .prologue
    .line 232
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mStatus:Lcom/cerience/reader/app/SerialAsyncTask$Status;

    return-object v0
.end method

.method public final isCancelled()Z
    .locals 1

    .prologue
    .line 307
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->isCancelled()Z

    move-result v0

    return v0
.end method

.method protected onCancelled()V
    .locals 0

    .prologue
    .line 296
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .prologue
    .line 274
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    .local p1, "result":Ljava/lang/Object;, "TResult;"
    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .prologue
    .line 260
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Object;)V
    .locals 0
    .param p1, "values"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TProgress;)V"
        }
    .end annotation

    .prologue
    .line 287
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    return-void
.end method

.method protected final varargs publishProgress([Ljava/lang/Object;)V
    .locals 3
    .param p1, "values"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TProgress;)V"
        }
    .end annotation

    .prologue
    .line 418
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>;"
    sget-object v0, Lcom/cerience/reader/app/SerialAsyncTask;->sHandler:Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;

    const/4 v1, 0x2

    .line 419
    new-instance v2, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;-><init>(Lcom/cerience/reader/app/SerialAsyncTask;[Ljava/lang/Object;)V

    .line 418
    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 419
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 420
    return-void
.end method
