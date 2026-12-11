.class Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;
.super Ljava/lang/Object;
.source "SerialAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SerialAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SerialAsyncTaskResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final mData:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TData;"
        }
    .end annotation
.end field

.field final mTask:Lcom/cerience/reader/app/SerialAsyncTask;


# direct methods
.method varargs constructor <init>(Lcom/cerience/reader/app/SerialAsyncTask;[Ljava/lang/Object;)V
    .locals 0
    .param p1, "task"    # Lcom/cerience/reader/app/SerialAsyncTask;
    .param p2, "data"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/app/SerialAsyncTask;",
            "[TData;)V"
        }
    .end annotation

    .prologue
    .line 456
    .local p0, "this":Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;, "Lcom/cerience/reader/app/SerialAsyncTask<TParams;TProgress;TResult;>.SerialAsyncTaskResult<TData;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    iput-object p1, p0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mTask:Lcom/cerience/reader/app/SerialAsyncTask;

    .line 458
    iput-object p2, p0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mData:[Ljava/lang/Object;

    .line 459
    return-void
.end method
