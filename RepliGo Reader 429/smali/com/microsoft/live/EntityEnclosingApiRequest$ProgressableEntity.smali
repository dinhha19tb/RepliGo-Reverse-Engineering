.class Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;
.super Lorg/apache/http/entity/HttpEntityWrapper;
.source "EntityEnclosingApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/EntityEnclosingApiRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProgressableEntity"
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


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 41
    const-class v0, Lcom/microsoft/live/EntityEnclosingApiRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Lorg/apache/http/HttpEntity;Ljava/util/List;)V
    .locals 1
    .param p1, "wrapped"    # Lorg/apache/http/HttpEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/http/HttpEntity;",
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 46
    .local p2, "listeners":Ljava/util/List;, "Ljava/util/List<Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;>;"
    invoke-direct {p0, p1}, Lorg/apache/http/entity/HttpEntityWrapper;-><init>(Lorg/apache/http/HttpEntity;)V

    .line 48
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 49
    :cond_0
    iput-object p2, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->listeners:Ljava/util/List;

    .line 50
    return-void
.end method


# virtual methods
.method public writeTo(Ljava/io/OutputStream;)V
    .locals 5
    .param p1, "outstream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 54
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->wrappedEntity:Lorg/apache/http/HttpEntity;

    new-instance v1, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;

    .line 55
    invoke-virtual {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->getContentLength()J

    move-result-wide v2

    .line 56
    iget-object v4, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->listeners:Ljava/util/List;

    invoke-direct {v1, p1, v2, v3, v4}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;-><init>(Ljava/io/OutputStream;JLjava/util/List;)V

    .line 54
    invoke-interface {v0, v1}, Lorg/apache/http/HttpEntity;->writeTo(Ljava/io/OutputStream;)V

    .line 60
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;->wrappedEntity:Lorg/apache/http/HttpEntity;

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->consumeContent()V

    .line 61
    return-void
.end method
