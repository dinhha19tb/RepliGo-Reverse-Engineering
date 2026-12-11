.class Lcom/cerience/reader/app/ThumbnailManager$1;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ThumbnailManager;->loadThumbnail(Lcom/cerience/reader/app/FileItem;ILandroid/view/View;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;

.field private final synthetic val$bitmap:Landroid/graphics/Bitmap;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;

.field private final synthetic val$listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

.field private final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;Lcom/cerience/reader/app/FileItem;ILandroid/graphics/Bitmap;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    iput-object p2, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    iput-object p3, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iput p4, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$pos:I

    iput-object p5, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$bitmap:Landroid/graphics/Bitmap;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 69
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$listener:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iget v2, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$pos:I

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;->onThumbnailComplete(Lcom/cerience/reader/app/FileItem;ILandroid/graphics/Bitmap;)V

    .line 70
    return-void
.end method
