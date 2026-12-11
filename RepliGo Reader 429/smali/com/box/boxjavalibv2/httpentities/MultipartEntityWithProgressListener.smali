.class public Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
.super Lorg/apache/http/entity/mime/MultipartEntity;
.source "MultipartEntityWithProgressListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;,
        Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$InterruptedMultipartException;
    }
.end annotation


# static fields
.field public static final ON_PROGRESS_UPDATE_THRESHOLD:I = 0x12c

.field private static onProgressUpdateThreshold:I


# instance fields
.field private mCountingOutputStream:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

.field private mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

.field private final parts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lorg/apache/http/entity/mime/content/ContentBody;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/16 v0, 0x12c

    sput v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->onProgressUpdateThreshold:I

    return-void
.end method

.method public constructor <init>(Lorg/apache/http/entity/mime/HttpMultipartMode;)V
    .locals 2
    .param p1, "mode"    # Lorg/apache/http/entity/mime/HttpMultipartMode;

    .prologue
    .line 50
    const/4 v0, 0x0

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lorg/apache/http/entity/mime/MultipartEntity;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->parts:Ljava/util/HashMap;

    .line 51
    return-void
.end method

.method static synthetic access$0()I
    .locals 1

    .prologue
    .line 28
    sget v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->onProgressUpdateThreshold:I

    return v0
.end method

.method public static setOnProgressUpdateThreshold(I)V
    .locals 0
    .param p0, "threshold"    # I

    .prologue
    .line 92
    sput p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->onProgressUpdateThreshold:I

    .line 93
    return-void
.end method


# virtual methods
.method public addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "contentBody"    # Lorg/apache/http/entity/mime/content/ContentBody;

    .prologue
    .line 55
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->parts:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    return-void
.end method

.method public getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->parts:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/entity/mime/content/ContentBody;

    return-object v0
.end method

.method public prepareParts()V
    .locals 4

    .prologue
    .line 69
    iget-object v1, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->parts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 72
    return-void

    .line 69
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 70
    .local v0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;>;"
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/http/entity/mime/content/ContentBody;

    invoke-super {p0, v1, v2}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    goto :goto_0
.end method

.method public setListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .prologue
    .line 81
    iput-object p1, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .line 82
    return-void
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 3
    .param p1, "outstream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 97
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mCountingOutputStream:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

    if-nez v0, :cond_0

    .line 98
    new-instance v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

    iget-object v1, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    invoke-direct {v0, p1, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;-><init>(Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mCountingOutputStream:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mCountingOutputStream:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

    invoke-super {p0, v0}, Lorg/apache/http/entity/mime/MultipartEntity;->writeTo(Ljava/io/OutputStream;)V

    .line 101
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    iget-object v1, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->mCountingOutputStream:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->getBytesTransferred()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;->onProgress(J)V

    .line 104
    :cond_1
    return-void
.end method
