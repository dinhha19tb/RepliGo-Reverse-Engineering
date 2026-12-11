.class Lcom/cerience/reader/app/GoogleDrive$DownloadTask$1;
.super Ljava/lang/Object;
.source "GoogleDrive.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/GoogleDrive$DownloadTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoogleDrive$DownloadTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask$1;->this$1:Lcom/cerience/reader/app/GoogleDrive$DownloadTask;

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 475
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$DownloadTask$1;->this$1:Lcom/cerience/reader/app/GoogleDrive$DownloadTask;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/GoogleDrive$DownloadTask;->cancel(Z)Z

    .line 476
    return-void
.end method
