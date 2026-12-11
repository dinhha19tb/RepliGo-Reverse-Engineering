.class Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver$1;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver$1;->this$1:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    .line 1333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1336
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver$1;->this$1:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->access$1(Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)Lcom/cerience/reader/app/FilesFragment;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/FilesFragment;->access$11(Lcom/cerience/reader/app/FilesFragment;Ljava/lang/String;)V

    .line 1337
    return-void
.end method
