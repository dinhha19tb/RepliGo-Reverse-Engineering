.class Lcom/cerience/reader/app/Box$2;
.super Ljava/lang/Object;
.source "Box.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Box;->upload(Lcom/cerience/reader/app/SyncService;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Box;

.field private final synthetic val$syncService:Lcom/cerience/reader/app/SyncService;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Box;Lcom/cerience/reader/app/SyncService;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Box$2;->this$0:Lcom/cerience/reader/app/Box;

    iput-object p2, p0, Lcom/cerience/reader/app/Box$2;->val$syncService:Lcom/cerience/reader/app/SyncService;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled()V
    .locals 0

    .prologue
    .line 195
    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
    .locals 0
    .param p1, "status"    # Ljava/lang/String;

    .prologue
    .line 191
    return-void
.end method

.method public onIOException(Ljava/io/IOException;)V
    .locals 0
    .param p1, "e"    # Ljava/io/IOException;

    .prologue
    .line 204
    return-void
.end method

.method public onProgress(J)V
    .locals 5
    .param p1, "bytesTransferred"    # J

    .prologue
    .line 199
    iget-object v0, p0, Lcom/cerience/reader/app/Box$2;->val$syncService:Lcom/cerience/reader/app/SyncService;

    const-wide/16 v1, 0x64

    mul-long/2addr v1, p1

    iget-object v3, p0, Lcom/cerience/reader/app/Box$2;->val$syncService:Lcom/cerience/reader/app/SyncService;

    iget-object v3, v3, Lcom/cerience/reader/app/SyncService;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v3

    div-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SyncService;->broadcastProgress(I)V

    .line 200
    return-void
.end method
