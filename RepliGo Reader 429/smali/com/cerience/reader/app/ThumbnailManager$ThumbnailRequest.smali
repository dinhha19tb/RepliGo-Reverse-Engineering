.class Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThumbnailRequest"
.end annotation


# static fields
.field static final CANCELLED:I = 0x1

.field static final ERROR:I = 0x2

.field static final PROCESSING:I


# instance fields
.field fileItem:Lcom/cerience/reader/app/FileItem;

.field listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

.field pos:I

.field status:I

.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/FileItem;ILcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V
    .locals 1
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "pos"    # I
    .param p4, "listener"    # Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    .prologue
    .line 462
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 463
    iput-object p4, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    .line 464
    iput-object p2, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 465
    iput p3, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    .line 466
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    .line 467
    return-void
.end method


# virtual methods
.method hasError()Z
    .locals 1

    .prologue
    .line 478
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isCanceled()Z
    .locals 1

    .prologue
    .line 482
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isValid()Z
    .locals 1

    .prologue
    .line 474
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method setStatus(I)V
    .locals 1
    .param p1, "status"    # I

    .prologue
    .line 470
    iget v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->status:I

    .line 471
    return-void
.end method
