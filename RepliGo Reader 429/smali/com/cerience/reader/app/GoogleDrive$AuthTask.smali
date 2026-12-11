.class Lcom/cerience/reader/app/GoogleDrive$AuthTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/GoogleDrive;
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

.field private intent:Landroid/content/Intent;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 292
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 293
    iput-object p2, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->activity:Landroid/app/Activity;

    .line 294
    iput-object p3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 295
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 7
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const v6, 0x7f040038

    .line 310
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v4, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v4, v4, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/cerience/reader/app/GoogleDrive;->access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v1

    .line 311
    .local v1, "drive":Lcom/google/api/services/drive/Drive;
    invoke-virtual {v1}, Lcom/google/api/services/drive/Drive;->about()Lcom/google/api/services/drive/Drive$About;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/api/services/drive/Drive$About;->get()Lcom/google/api/services/drive/Drive$About$Get;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/api/services/drive/Drive$About$Get;->execute()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/services/drive/model/About;

    .line 312
    .local v0, "about":Lcom/google/api/services/drive/model/About;
    iget-object v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesUsed()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/cerience/reader/app/GoogleDrive;->quotaUsed:J

    .line 313
    iget-object v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-virtual {v0}, Lcom/google/api/services/drive/model/About;->getQuotaBytesTotal()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/cerience/reader/app/GoogleDrive;->quotaTotal:J
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 324
    .end local v0    # "about":Lcom/google/api/services/drive/model/About;
    .end local v1    # "drive":Lcom/google/api/services/drive/Drive;
    :goto_0
    const/4 v3, 0x0

    return-object v3

    .line 314
    :catch_0
    move-exception v2

    .line 315
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    const v3, 0x7f040033

    iput v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    .line 316
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->intent:Landroid/content/Intent;

    goto :goto_0

    .line 317
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    :catch_1
    move-exception v2

    .line 318
    .local v2, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    iput v6, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    .line 319
    invoke-virtual {v2}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V

    goto :goto_0

    .line 320
    .end local v2    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_2
    move-exception v2

    .line 321
    .local v2, "e":Ljava/io/IOException;
    iput v6, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    .line 322
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 329
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 330
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 331
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    if-nez v0, :cond_1

    .line 332
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V

    .line 344
    :cond_0
    :goto_0
    return-void

    .line 333
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 339
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->intent:Landroid/content/Intent;

    iget-object v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/GoogleDrive;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    goto :goto_0

    .line 341
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    const/4 v2, 0x0

    iget v3, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    .line 299
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->dlg:Landroid/app/ProgressDialog;

    .line 300
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 301
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->activity:Landroid/app/Activity;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 302
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 303
    return-void
.end method
