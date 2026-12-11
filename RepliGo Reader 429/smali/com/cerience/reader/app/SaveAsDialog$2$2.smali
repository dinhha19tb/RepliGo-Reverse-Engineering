.class Lcom/cerience/reader/app/SaveAsDialog$2$2;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SaveAsDialog$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/SaveAsDialog$2;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$2;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 125
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2$2;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog$2;->access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SaveAsDialog;->access$3(Lcom/cerience/reader/app/SaveAsDialog;Z)V

    .line 126
    return-void
.end method
