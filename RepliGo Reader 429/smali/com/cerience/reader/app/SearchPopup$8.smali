.class Lcom/cerience/reader/app/SearchPopup$8;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$8;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 166
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$8;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$8;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 168
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$8;->this$0:Lcom/cerience/reader/app/SearchPopup;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->access$4(Lcom/cerience/reader/app/SearchPopup;Z)V

    .line 169
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$8;->this$0:Lcom/cerience/reader/app/SearchPopup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->access$5(Lcom/cerience/reader/app/SearchPopup;Z)V

    .line 170
    return-void
.end method
