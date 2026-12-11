.class Lcom/cerience/reader/app/FilesFragment$4;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$4;->this$0:Lcom/cerience/reader/app/FilesFragment;

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 325
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 326
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$4;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$4;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment$4;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v1}, Lcom/cerience/reader/app/FilesFragment;->access$13(Lcom/cerience/reader/app/FilesFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/FileItem;->getParent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V

    .line 329
    const/4 v0, 0x1

    .line 332
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
