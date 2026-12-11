.class Lcom/cerience/reader/app/ServiceRequest$1;
.super Landroid/os/Handler;
.source "ServiceRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ServiceRequest;->showProgress(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ServiceRequest;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ServiceRequest;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    .line 184
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "message"    # Landroid/os/Message;

    .prologue
    .line 188
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_progress:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_0

    .line 189
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_progress:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 190
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/cerience/reader/app/ServiceRequest;->_progress:Landroid/app/ProgressDialog;

    .line 194
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-boolean v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_cancelled:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_response:Ljava/util/Hashtable;

    if-eqz v1, :cond_1

    .line 195
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_response:Ljava/util/Hashtable;

    const-string v2, "msg"

    invoke-virtual {v1, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 196
    .local v0, "msg":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 197
    iget-object v1, p0, Lcom/cerience/reader/app/ServiceRequest$1;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    iget-object v1, v1, Lcom/cerience/reader/app/ServiceRequest;->_ctx:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 200
    .end local v0    # "msg":Ljava/lang/String;
    :cond_1
    return-void
.end method
