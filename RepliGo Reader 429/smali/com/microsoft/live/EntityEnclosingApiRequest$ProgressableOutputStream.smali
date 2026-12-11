.class Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;
.super Ljava/io/FilterOutputStream;
.source "EntityEnclosingApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/EntityEnclosingApiRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProgressableOutputStream"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;",
            ">;"
        }
    .end annotation
.end field

.field numBytesWritten:J

.field totalBytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 68
    const-class v0, Lcom/microsoft/live/EntityEnclosingApiRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Ljava/io/OutputStream;JLjava/util/List;)V
    .locals 3
    .param p1, "outstream"    # Ljava/io/OutputStream;
    .param p2, "totalBytes"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "J",
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "listeners":Ljava/util/List;, "Ljava/util/List<Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;>;"
    const-wide/16 v1, 0x0

    .line 77
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 79
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    cmp-long v0, p2, v1

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 80
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p4, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 82
    :cond_1
    iput-object p4, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->listeners:Ljava/util/List;

    .line 83
    iput-wide v1, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    .line 84
    iput-wide p2, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->totalBytes:J

    .line 85
    return-void
.end method

.method private notifyListeners()V
    .locals 6

    .prologue
    .line 112
    sget-boolean v1, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    iget-wide v1, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    iget-wide v3, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->totalBytes:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 117
    return-void

    .line 114
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;

    .line 115
    .local v0, "listener":Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;, "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;"
    iget-wide v2, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->totalBytes:J

    iget-wide v4, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    invoke-interface {v0, v2, v3, v4, v5}, Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;->onProgress(JJ)V

    goto :goto_0
.end method


# virtual methods
.method public write(I)V
    .locals 4
    .param p1, "oneByte"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 105
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 107
    iget-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    .line 108
    invoke-direct {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->notifyListeners()V

    .line 109
    return-void
.end method

.method public write([B)V
    .locals 4
    .param p1, "buffer"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 89
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 91
    iget-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    array-length v2, p1

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    .line 92
    invoke-direct {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->notifyListeners()V

    .line 93
    return-void
.end method

.method public write([BII)V
    .locals 4
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 97
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 99
    iget-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->numBytesWritten:J

    .line 100
    invoke-direct {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;->notifyListeners()V

    .line 101
    return-void
.end method
