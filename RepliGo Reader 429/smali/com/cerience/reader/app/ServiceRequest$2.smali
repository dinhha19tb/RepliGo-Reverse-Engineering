.class Lcom/cerience/reader/app/ServiceRequest$2;
.super Ljava/lang/Object;
.source "ServiceRequest.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/ServiceRequest$2;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 209
    iget-object v0, p0, Lcom/cerience/reader/app/ServiceRequest$2;->this$0:Lcom/cerience/reader/app/ServiceRequest;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/cerience/reader/app/ServiceRequest;->_cancelled:Z

    .line 210
    return-void
.end method
