.class Lcom/cerience/reader/app/PasswordDialog$2;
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
    iput-object p1, p0, Lcom/cerience/reader/app/PasswordDialog$2;->this$0:Lcom/cerience/reader/app/PasswordDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/PasswordDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/app/PasswordDialog$2;->val$rv:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    .line 47
    return-void
.end method
