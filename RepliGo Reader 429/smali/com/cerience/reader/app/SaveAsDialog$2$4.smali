.class Lcom/cerience/reader/app/SaveAsDialog$2$4;
.super Ljava/lang/Object;
.source "SaveAsDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SaveAsDialog$2;Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$4;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    iput-object p2, p0, Lcom/cerience/reader/app/SaveAsDialog$2$4;->val$rv:Lcom/cerience/reader/app/RenderView;

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 156
    iget-object v0, p0, Lcom/cerience/reader/app/SaveAsDialog$2$4;->this$1:Lcom/cerience/reader/app/SaveAsDialog$2;

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog$2;->access$0(Lcom/cerience/reader/app/SaveAsDialog$2;)Lcom/cerience/reader/app/SaveAsDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/SaveAsDialog;->access$2(Lcom/cerience/reader/app/SaveAsDialog;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/SaveAsDialog$2$4;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 157
    return-void
.end method
