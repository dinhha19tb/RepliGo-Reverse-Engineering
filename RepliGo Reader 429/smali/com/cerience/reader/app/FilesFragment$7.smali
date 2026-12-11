.class Lcom/cerience/reader/app/FilesFragment$7;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V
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
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$7;->this$0:Lcom/cerience/reader/app/FilesFragment;

    .line 1011
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 1013
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$7;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment;->access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AccountManager;->finishAuthentication(Lcom/cerience/reader/app/Account;)V

    .line 1014
    return-void
.end method
