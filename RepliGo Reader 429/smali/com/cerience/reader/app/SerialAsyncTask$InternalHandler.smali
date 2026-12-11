.class Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;
.super Landroid/os/Handler;
.source "SerialAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SerialAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InternalHandler"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 427
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;)V
    .locals 0

    .prologue
    .line 427
    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask$InternalHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 431
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;

    .line 432
    .local v0, "result":Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    .line 444
    :goto_0
    return-void

    .line 435
    :pswitch_0
    iget-object v1, v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mTask:Lcom/cerience/reader/app/SerialAsyncTask;

    iget-object v2, v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mData:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v1, v2}, Lcom/cerience/reader/app/SerialAsyncTask;->access$0(Lcom/cerience/reader/app/SerialAsyncTask;Ljava/lang/Object;)V

    goto :goto_0

    .line 438
    :pswitch_1
    iget-object v1, v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mTask:Lcom/cerience/reader/app/SerialAsyncTask;

    iget-object v2, v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mData:[Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/SerialAsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    goto :goto_0

    .line 441
    :pswitch_2
    iget-object v1, v0, Lcom/cerience/reader/app/SerialAsyncTask$SerialAsyncTaskResult;->mTask:Lcom/cerience/reader/app/SerialAsyncTask;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SerialAsyncTask;->onCancelled()V

    goto :goto_0

    .line 432
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
