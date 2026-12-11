.class Lcom/cerience/reader/app/FilesFragment$2;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$2;->this$0:Lcom/cerience/reader/app/FilesFragment;

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 295
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$2;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment;->access$12(Lcom/cerience/reader/app/FilesFragment;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$2;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment;->access$12(Lcom/cerience/reader/app/FilesFragment;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 298
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 299
    return-void
.end method
