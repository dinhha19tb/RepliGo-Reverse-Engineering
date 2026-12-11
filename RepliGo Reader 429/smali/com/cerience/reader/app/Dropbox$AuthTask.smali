.class Lcom/cerience/reader/app/Dropbox$AuthTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Dropbox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AuthTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private dlg:Landroid/app/ProgressDialog;

.field private err:I

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Dropbox;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 253
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 254
    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->activity:Landroid/app/Activity;

    .line 255
    iput-object p3, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 256
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$AuthTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 5
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 270
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v2}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dropbox/client2/DropboxAPI;->accountInfo()Lcom/dropbox/client2/DropboxAPI$Account;

    move-result-object v0

    .line 271
    .local v0, "account":Lcom/dropbox/client2/DropboxAPI$Account;, "Lcom/dropbox/client2/DropboxAPI$Account;"
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->displayName:Ljava/lang/String;

    iput-object v3, v2, Lcom/cerience/reader/app/Dropbox;->userName:Ljava/lang/String;

    .line 272
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-wide v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quotaNormal:J

    iput-wide v3, v2, Lcom/cerience/reader/app/Dropbox;->quotaUsed:J

    .line 273
    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-wide v3, v0, Lcom/dropbox/client2/DropboxAPI$Account;->quota:J

    iput-wide v3, v2, Lcom/cerience/reader/app/Dropbox;->quotaTotal:J
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxSSLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 286
    .end local v0    # "account":Lcom/dropbox/client2/DropboxAPI$Account;, "Lcom/dropbox/client2/DropboxAPI$Account;"
    :goto_0
    const/4 v2, 0x0

    return-object v2

    .line 274
    :catch_0
    move-exception v1

    .line 275
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxSSLException;
    const v2, 0x7f040052

    iput v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    .line 276
    invoke-virtual {v1}, Lcom/dropbox/client2/exception/DropboxSSLException;->printStackTrace()V

    goto :goto_0

    .line 277
    .end local v1    # "e":Lcom/dropbox/client2/exception/DropboxSSLException;
    :catch_1
    move-exception v1

    .line 278
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxIOException;
    const v2, 0x7f040038

    iput v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    .line 279
    invoke-virtual {v1}, Lcom/dropbox/client2/exception/DropboxIOException;->printStackTrace()V

    goto :goto_0

    .line 280
    .end local v1    # "e":Lcom/dropbox/client2/exception/DropboxIOException;
    :catch_2
    move-exception v1

    .line 281
    .local v1, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    const v2, 0x7f040033

    iput v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    goto :goto_0

    .line 282
    .end local v1    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_3
    move-exception v1

    .line 283
    .local v1, "e":Ljava/lang/Exception;
    const v2, 0x7f040045

    iput v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    .line 284
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$AuthTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 291
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 292
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 293
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    if-nez v0, :cond_1

    .line 294
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V

    .line 305
    :cond_0
    :goto_0
    return-void

    .line 295
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 300
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    invoke-virtual {v0, v1, v3, v2}, Lcom/cerience/reader/app/Dropbox;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    goto :goto_0

    .line 302
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    .line 260
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->dlg:Landroid/app/ProgressDialog;

    .line 261
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 262
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->activity:Landroid/app/Activity;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 263
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 264
    return-void
.end method
