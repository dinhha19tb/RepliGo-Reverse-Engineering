.class abstract Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "ThumbnailThread"
.end annotation


# static fields
.field protected static final STATE_IDLE:I = 0x0

.field protected static final STATE_STOPPED:I = 0x1


# instance fields
.field protected activity:Landroid/app/Activity;

.field protected curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

.field protected requests:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList",
            "<",
            "Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;",
            ">;"
        }
    .end annotation
.end field

.field protected state:I

.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;

.field protected thread:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V
    .locals 1
    .param p2, "activity"    # Landroid/app/Activity;

    .prologue
    .line 144
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    .line 145
    iput-object p2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->activity:Landroid/app/Activity;

    .line 146
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    .line 147
    return-void
.end method


# virtual methods
.method cancel(IZ)V
    .locals 4
    .param p1, "pos"    # I
    .param p2, "error"    # Z

    .prologue
    .line 195
    monitor-enter p0

    .line 196
    const/4 v0, 0x0

    .line 197
    .local v0, "cancel":Z
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget v2, v2, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    if-ne v2, p1, :cond_2

    .line 198
    const/4 v0, 0x1

    .line 199
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->setStatus(I)V

    .line 210
    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 211
    invoke-virtual {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->cancelProcess()V

    .line 212
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 195
    :cond_1
    monitor-exit p0

    .line 215
    return-void

    .line 200
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 201
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    .line 202
    .local v1, "req":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    iget v3, v1, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    if-ne v3, p1, :cond_3

    .line 203
    const/4 v0, 0x1

    .line 204
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->setStatus(I)V

    .line 205
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 195
    .end local v1    # "req":Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method cancelAll()V
    .locals 3

    .prologue
    .line 177
    monitor-enter p0

    .line 178
    const/4 v0, 0x0

    .line 179
    .local v0, "cancel":Z
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    if-eqz v1, :cond_0

    .line 180
    const/4 v0, 0x1

    .line 181
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->setStatus(I)V

    .line 182
    invoke-virtual {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->cancelProcess()V

    .line 184
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 185
    const/4 v0, 0x1

    .line 186
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 188
    :cond_1
    if-eqz v0, :cond_2

    .line 189
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 177
    :cond_2
    monitor-exit p0

    .line 192
    return-void

    .line 177
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected cancelProcess()V
    .locals 0

    .prologue
    .line 242
    return-void
.end method

.method get(Lcom/cerience/reader/app/FileItem;ILcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V
    .locals 3
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "pos"    # I
    .param p3, "listener"    # Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    .prologue
    .line 156
    monitor-enter p0

    .line 157
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    new-instance v1, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {v1, v2, p1, p2, p3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/FileItem;ILcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 158
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 156
    monitor-exit p0

    .line 160
    return-void

    .line 156
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected abstract process()V
.end method

.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 221
    :cond_0
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 222
    :goto_0
    :try_start_1
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 221
    :cond_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    :try_start_2
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->requests:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 227
    invoke-virtual {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->process()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 232
    :cond_2
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    if-ne v0, v2, :cond_0

    .line 238
    :cond_3
    :goto_1
    return-void

    .line 223
    :cond_4
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    .line 221
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 229
    :catch_0
    move-exception v0

    .line 232
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 231
    :catchall_1
    move-exception v0

    .line 232
    iget v1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    if-eq v1, v2, :cond_3

    .line 236
    throw v0
.end method

.method start()V
    .locals 2

    .prologue
    .line 150
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    .line 151
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 152
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 153
    return-void
.end method

.method stop()V
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 164
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->state:I

    .line 165
    monitor-enter p0

    .line 166
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 165
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 171
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->thread:Ljava/lang/Thread;

    .line 172
    invoke-virtual {p0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;->stopProcess()V

    .line 174
    :cond_0
    return-void

    .line 165
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 170
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected stopProcess()V
    .locals 0

    .prologue
    .line 243
    return-void
.end method
