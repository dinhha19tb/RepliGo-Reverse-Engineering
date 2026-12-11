.class Lcom/cerience/reader/app/SerialAsyncTask$2;
.super Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;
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
        "Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable",
        "<TParams;TResult;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SerialAsyncTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SerialAsyncTask;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SerialAsyncTask$2;->this$0:Lcom/cerience/reader/app/SerialAsyncTask;

    .line 189
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;-><init>(Lcom/cerience/reader/app/SerialAsyncTask$WorkerRunnable;)V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 191
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 192
    iget-object v0, p0, Lcom/cerience/reader/app/SerialAsyncTask$2;->this$0:Lcom/cerience/reader/app/SerialAsyncTask;

    iget-object v1, p0, Lcom/cerience/reader/app/SerialAsyncTask$2;->mParams:[Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SerialAsyncTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
