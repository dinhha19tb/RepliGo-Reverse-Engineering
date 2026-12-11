.class Lcom/cerience/reader/app/PasswordDialog$1;
.super Ljava/lang/Object;
.source "PasswordDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/PasswordDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/PasswordDialog;

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/PasswordDialog;Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/PasswordDialog$1;->this$0:Lcom/cerience/reader/app/PasswordDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/PasswordDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 39
    iget-object v0, p0, Lcom/cerience/reader/app/PasswordDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/PasswordDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/PasswordDialog$1;->this$0:Lcom/cerience/reader/app/PasswordDialog;

    invoke-static {v2}, Lcom/cerience/reader/app/PasswordDialog;->access$0(Lcom/cerience/reader/app/PasswordDialog;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->loadDoc(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    return-void
.end method
