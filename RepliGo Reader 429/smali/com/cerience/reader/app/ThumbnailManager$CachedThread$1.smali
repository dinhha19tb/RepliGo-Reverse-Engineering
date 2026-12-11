.class Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->process()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

.field private final synthetic val$bitmap:Landroid/graphics/Bitmap;

.field private final synthetic val$request:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager$CachedThread;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;Landroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->this$1:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    iput-object p2, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$request:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iput-object p3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$bitmap:Landroid/graphics/Bitmap;

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 440
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$request:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v0, v0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$request:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$request:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget v2, v2, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;->onThumbnailComplete(Lcom/cerience/reader/app/FileItem;ILandroid/graphics/Bitmap;)V

    .line 441
    return-void
.end method
