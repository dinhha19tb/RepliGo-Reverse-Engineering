.class Lcom/microsoft/live/ApiRequestAsync;
.super Landroid/os/AsyncTask;
.source "ApiRequestAsync.java"

# interfaces
.implements Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/ApiRequestAsync$Observer;,
        Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;,
        Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;,
        Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResponseType:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Long;",
        "Ljava/lang/Runnable;",
        ">;",
        "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final observers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/microsoft/live/ApiRequestAsync$Observer",
            "<TResponseType;>;>;"
        }
    .end annotation
.end field

.field private final progressListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;",
            ">;"
        }
    .end annotation
.end field

.field private final request:Lcom/microsoft/live/ApiRequest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/microsoft/live/ApiRequest",
            "<TResponseType;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 20
    const-class v0, Lcom/microsoft/live/ApiRequestAsync;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/ApiRequestAsync;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/ApiRequest;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequest",
            "<TResponseType;>;)V"
        }
    .end annotation

    .prologue
    .line 123
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "request":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TResponseType;>;"
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->observers:Ljava/util/ArrayList;

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->progressListeners:Ljava/util/ArrayList;

    .line 124
    sget-boolean v0, Lcom/microsoft/live/ApiRequestAsync;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 126
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/ApiRequestAsync;->request:Lcom/microsoft/live/ApiRequest;

    .line 127
    return-void
.end method

.method public constructor <init>(Lcom/microsoft/live/EntityEnclosingApiRequest;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/EntityEnclosingApiRequest",
            "<TResponseType;>;)V"
        }
    .end annotation

    .prologue
    .line 108
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "request":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TResponseType;>;"
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->observers:Ljava/util/ArrayList;

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->progressListeners:Ljava/util/ArrayList;

    .line 109
    sget-boolean v0, Lcom/microsoft/live/ApiRequestAsync;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 113
    :cond_0
    invoke-virtual {p1, p0}, Lcom/microsoft/live/EntityEnclosingApiRequest;->addListener(Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;)Z

    .line 115
    iput-object p1, p0, Lcom/microsoft/live/ApiRequestAsync;->request:Lcom/microsoft/live/ApiRequest;

    .line 116
    return-void
.end method

.method static synthetic access$3(Lcom/microsoft/live/ApiRequestAsync;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->observers:Ljava/util/ArrayList;

    return-object v0
.end method

.method public static newInstance(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/ApiRequestAsync;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/microsoft/live/ApiRequest",
            "<TT;>;)",
            "Lcom/microsoft/live/ApiRequestAsync",
            "<TT;>;"
        }
    .end annotation

    .prologue
    .line 77
    .local p0, "request":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<TT;>;"
    new-instance v0, Lcom/microsoft/live/ApiRequestAsync;

    invoke-direct {v0, p0}, Lcom/microsoft/live/ApiRequestAsync;-><init>(Lcom/microsoft/live/ApiRequest;)V

    return-object v0
.end method

.method public static newInstance(Lcom/microsoft/live/EntityEnclosingApiRequest;)Lcom/microsoft/live/ApiRequestAsync;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/microsoft/live/EntityEnclosingApiRequest",
            "<TT;>;)",
            "Lcom/microsoft/live/ApiRequestAsync",
            "<TT;>;"
        }
    .end annotation

    .prologue
    .line 88
    .local p0, "request":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TT;>;"
    new-instance v0, Lcom/microsoft/live/ApiRequestAsync;

    invoke-direct {v0, p0}, Lcom/microsoft/live/ApiRequestAsync;-><init>(Lcom/microsoft/live/EntityEnclosingApiRequest;)V

    return-object v0
.end method


# virtual methods
.method public addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequestAsync$Observer",
            "<TResponseType;>;)Z"
        }
    .end annotation

    .prologue
    .line 130
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequestAsync$Observer;, "Lcom/microsoft/live/ApiRequestAsync$Observer<TResponseType;>;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public addProgressObserver(Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;)Z
    .locals 1

    .prologue
    .line 134
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;, "Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->progressListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/ApiRequestAsync;->doInBackground([Ljava/lang/Void;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Runnable;
    .locals 3
    .param p1, "args"    # [Ljava/lang/Void;

    .prologue
    .line 155
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    :try_start_0
    iget-object v2, p0, Lcom/microsoft/live/ApiRequestAsync;->request:Lcom/microsoft/live/ApiRequest;

    invoke-virtual {v2}, Lcom/microsoft/live/ApiRequest;->execute()Ljava/lang/Object;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 160
    .local v1, "response":Ljava/lang/Object;, "TResponseType;"
    new-instance v2, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;

    invoke-direct {v2, p0, v1}, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;-><init>(Lcom/microsoft/live/ApiRequestAsync;Ljava/lang/Object;)V

    .end local v1    # "response":Ljava/lang/Object;, "TResponseType;"
    :goto_0
    return-object v2

    .line 156
    :catch_0
    move-exception v0

    .line 157
    .local v0, "e":Lcom/microsoft/live/LiveOperationException;
    new-instance v2, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;

    invoke-direct {v2, p0, v0}, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;-><init>(Lcom/microsoft/live/ApiRequestAsync;Lcom/microsoft/live/LiveOperationException;)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/ApiRequestAsync;->onPostExecute(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "result"    # Ljava/lang/Runnable;

    .prologue
    .line 165
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 166
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 167
    return-void
.end method

.method public onProgress(JJ)V
    .locals 3
    .param p1, "totalBytes"    # J
    .param p3, "numBytesWritten"    # J

    .prologue
    .line 139
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Long;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p0, v0}, Lcom/microsoft/live/ApiRequestAsync;->publishProgress([Ljava/lang/Object;)V

    .line 140
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Long;)V
    .locals 3
    .param p1, "values"    # [Ljava/lang/Long;

    .prologue
    .line 171
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    iget-object v1, p0, Lcom/microsoft/live/ApiRequestAsync;->progressListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 174
    return-void

    .line 171
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;

    .line 172
    .local v0, "listener":Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;, "Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;"
    invoke-interface {v0, p1}, Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;->onProgress([Ljava/lang/Long;)V

    goto :goto_0
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/ApiRequestAsync;->onProgressUpdate([Ljava/lang/Long;)V

    return-void
.end method

.method public removeObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequestAsync$Observer",
            "<TResponseType;>;)Z"
        }
    .end annotation

    .prologue
    .line 143
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequestAsync$Observer;, "Lcom/microsoft/live/ApiRequestAsync$Observer<TResponseType;>;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public removeProgressObserver(Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;)Z
    .locals 1

    .prologue
    .line 147
    .local p0, "this":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<TResponseType;>;"
    .local p1, "observer":Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;, "Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;"
    iget-object v0, p0, Lcom/microsoft/live/ApiRequestAsync;->progressListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
