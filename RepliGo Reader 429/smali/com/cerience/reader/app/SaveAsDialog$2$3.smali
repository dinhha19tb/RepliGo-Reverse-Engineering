.class Lcom/cerience/reader/app/SaveAsDialog$2$3;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

.field private final synthetic val$saveAsDlg:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog$2;Landroid/app/AlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$3;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    iput-object p2, p0, Lcom/cerience/reader/app/SaveAsDialog$2$3;->val$saveAsDlg:Landroid/app/AlertDialog;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 134
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2$3;->val$saveAsDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 135
    return-void
.end method
