.class Lcom/cerience/reader/app/SearchPopup$9;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;->showVirtualKeyboard(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;

.field private final synthetic val$show:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$9;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iput-boolean p2, p0, Lcom/cerience/reader/app/SearchPopup$9;->val$show:Z

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 235
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$9;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 236
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-boolean v1, p0, Lcom/cerience/reader/app/SearchPopup$9;->val$show:Z

    if-eqz v1, :cond_0

    .line 237
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$9;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v1}, Lcom/cerience/reader/app/SearchPopup;->access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 238
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$9;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v1}, Lcom/cerience/reader/app/SearchPopup;->access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 242
    :goto_0
    return-void

    .line 240
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$9;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v1}, Lcom/cerience/reader/app/SearchPopup;->access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0
.end method
