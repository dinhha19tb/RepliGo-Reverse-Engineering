.class Lcom/cerience/reader/app/NoteDialog$3;
.super Ljava/lang/Object;
.source "NoteDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/NoteDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/NoteDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/NoteDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/NoteDialog$3;->this$0:Lcom/cerience/reader/app/NoteDialog;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 69
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$3;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$0(Lcom/cerience/reader/app/NoteDialog;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 70
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$3;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-virtual {v1}, Lcom/cerience/reader/app/NoteDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 71
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/cerience/reader/app/NoteDialog$3;->this$0:Lcom/cerience/reader/app/NoteDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/NoteDialog;->access$0(Lcom/cerience/reader/app/NoteDialog;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 72
    return-void
.end method
