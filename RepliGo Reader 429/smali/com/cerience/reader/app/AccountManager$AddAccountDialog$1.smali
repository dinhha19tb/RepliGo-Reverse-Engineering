.class Lcom/cerience/reader/app/AccountManager$AddAccountDialog$1;
.super Ljava/lang/Object;
.source "AccountManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AccountManager$AddAccountDialog;-><init>(Lcom/cerience/reader/app/AccountManager;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$1;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 314
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$1;->this$1:Lcom/cerience/reader/app/AccountManager$AddAccountDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->dismiss()V

    .line 315
    return-void
.end method
