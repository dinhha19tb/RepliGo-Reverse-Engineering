.class Lcom/cerience/reader/app/GoogleDrive$1;
.super Landroid/app/ProgressDialog;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoogleDrive;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field hadFocus:Z

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)V
    .locals 1
    .param p2, "$anonymous0"    # Landroid/content/Context;

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$1;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    .line 195
    invoke-direct {p0, p2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 196
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/GoogleDrive$1;->hadFocus:Z

    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "hasFocus"    # Z

    .prologue
    .line 200
    invoke-super {p0, p1}, Landroid/app/ProgressDialog;->onWindowFocusChanged(Z)V

    .line 201
    iget-boolean v0, p0, Lcom/cerience/reader/app/GoogleDrive$1;->hadFocus:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 202
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/GoogleDrive$1;->hadFocus:Z

    .line 206
    :cond_0
    :goto_0
    return-void

    .line 203
    :cond_1
    iget-boolean v0, p0, Lcom/cerience/reader/app/GoogleDrive$1;->hadFocus:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p0}, Lcom/cerience/reader/app/GoogleDrive$1;->dismiss()V

    goto :goto_0
.end method
