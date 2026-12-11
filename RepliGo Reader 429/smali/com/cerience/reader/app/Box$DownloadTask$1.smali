.class Lcom/cerience/reader/app/Box$DownloadTask$1;
.super Ljava/lang/Object;
.source "Box.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Box$DownloadTask;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Box$DownloadTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Box$DownloadTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Box$DownloadTask$1;->this$1:Lcom/cerience/reader/app/Box$DownloadTask;

    .line 424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 427
    iget-object v0, p0, Lcom/cerience/reader/app/Box$DownloadTask$1;->this$1:Lcom/cerience/reader/app/Box$DownloadTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Box$DownloadTask;->cancel(Z)Z

    .line 428
    return-void
.end method
