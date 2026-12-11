.class Lcom/cerience/reader/app/MicrosoftSkyDrive$1;
.super Ljava/lang/Object;
.source "MicrosoftSkyDrive.java"

# interfaces
.implements Lcom/microsoft/live/LiveAuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;->startAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

.field private final synthetic val$operationListener:Lcom/cerience/reader/app/OperationListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iput-object p2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V
    .locals 4
    .param p1, "status"    # Lcom/microsoft/live/LiveStatus;
    .param p2, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p3, "userState"    # Ljava/lang/Object;

    .prologue
    const/4 v3, 0x0

    .line 183
    sget-object v0, Lcom/microsoft/live/LiveStatus;->CONNECTED:Lcom/microsoft/live/LiveStatus;

    if-ne p1, v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    new-instance v1, Lcom/microsoft/live/LiveConnectClient;

    invoke-direct {v1, p2}, Lcom/microsoft/live/LiveConnectClient;-><init>(Lcom/microsoft/live/LiveConnectSession;)V

    invoke-static {v0, v1}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$1(Lcom/cerience/reader/app/MicrosoftSkyDrive;Lcom/microsoft/live/LiveConnectClient;)V

    .line 185
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-interface {v0, v1}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V

    .line 192
    :goto_0
    return-void

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-static {v0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$2(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveAuthClient;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/microsoft/live/LiveAuthClient;->logout(Lcom/microsoft/live/LiveAuthListener;)V

    .line 189
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    .line 190
    const v2, 0x7f040038

    .line 189
    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0
.end method

.method public onAuthError(Lcom/microsoft/live/LiveAuthException;Ljava/lang/Object;)V
    .locals 4
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;
    .param p2, "userState"    # Ljava/lang/Object;

    .prologue
    const/4 v3, 0x0

    .line 196
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-static {v0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$2(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveAuthClient;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/microsoft/live/LiveAuthClient;->logout(Lcom/microsoft/live/LiveAuthListener;)V

    .line 197
    invoke-virtual {p1}, Lcom/microsoft/live/LiveAuthException;->getError()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/microsoft/live/LiveAuthException;->getError()Ljava/lang/String;

    move-result-object v0

    const-string v1, "access_denied"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 209
    :cond_0
    :goto_0
    return-void

    .line 201
    :cond_1
    invoke-virtual {p1}, Lcom/microsoft/live/LiveAuthException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 202
    invoke-virtual {p1}, Lcom/microsoft/live/LiveAuthException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "The user cancelled the login operation."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$1;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    .line 208
    const v2, 0x7f040038

    .line 207
    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    goto :goto_0
.end method
