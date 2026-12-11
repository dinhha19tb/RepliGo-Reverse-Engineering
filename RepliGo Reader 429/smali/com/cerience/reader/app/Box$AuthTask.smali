.class Lcom/cerience/reader/app/Box$AuthTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Box.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Box;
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

.field final synthetic this$0:Lcom/cerience/reader/app/Box;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Box;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 248
    iput-object p1, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 249
    iput-object p2, p0, Lcom/cerience/reader/app/Box$AuthTask;->activity:Landroid/app/Activity;

    .line 250
    iput-object p3, p0, Lcom/cerience/reader/app/Box$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 251
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$AuthTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 7
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    const/4 v6, 0x0

    const v5, 0x7f040033

    .line 265
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v2}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getUsersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getCurrentUser(Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;

    move-result-object v0

    .line 266
    .local v0, "boxUser":Lcom/box/boxjavalibv2/dao/BoxUser;
    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getLogin()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/cerience/reader/app/Box;->userName:Ljava/lang/String;

    .line 267
    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceUsed()Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->longValue()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/cerience/reader/app/Box;->quotaUsed:J

    .line 268
    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxUser;->getSpaceAmount()Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Double;->longValue()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/cerience/reader/app/Box;->quotaTotal:J
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 278
    .end local v0    # "boxUser":Lcom/box/boxjavalibv2/dao/BoxUser;
    :goto_0
    return-object v6

    .line 269
    :catch_0
    move-exception v1

    .line 270
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    iput v5, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    .line 271
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V

    goto :goto_0

    .line 272
    .end local v1    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_1
    move-exception v1

    .line 273
    .local v1, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v2}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v2

    if-nez v2, :cond_0

    .line 274
    iput v5, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    .line 276
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 275
    :cond_0
    const v2, 0x7f040038

    iput v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$AuthTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    const/4 v3, 0x0

    .line 283
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 284
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 285
    iget v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    if-nez v0, :cond_1

    .line 286
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V

    .line 297
    :cond_0
    :goto_0
    return-void

    .line 287
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_2

    .line 292
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$AuthTask;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    invoke-virtual {v0, v1, v3, v2}, Lcom/cerience/reader/app/Box;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z

    goto :goto_0

    .line 294
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$AuthTask;->this$0:Lcom/cerience/reader/app/Box;

    iget v2, p0, Lcom/cerience/reader/app/Box$AuthTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 3

    .prologue
    .line 255
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$AuthTask;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->dlg:Landroid/app/ProgressDialog;

    .line 256
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 257
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->dlg:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$AuthTask;->activity:Landroid/app/Activity;

    const v2, 0x7f0400d7

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 258
    iget-object v0, p0, Lcom/cerience/reader/app/Box$AuthTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 259
    return-void
.end method
