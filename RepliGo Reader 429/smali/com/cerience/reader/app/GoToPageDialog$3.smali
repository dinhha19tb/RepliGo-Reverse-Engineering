.class Lcom/cerience/reader/app/GoToPageDialog$3;
.super Ljava/lang/Object;
.source "GoToPageDialog.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoToPageDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/GoToPageDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoToPageDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoToPageDialog$3;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x1

    .line 79
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 80
    const/16 v2, 0x42

    if-ne p2, v2, :cond_1

    .line 82
    iget-object v2, p0, Lcom/cerience/reader/app/GoToPageDialog$3;->this$0:Lcom/cerience/reader/app/GoToPageDialog;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/GoToPageDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 83
    .local v0, "btn":Landroid/widget/Button;
    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 87
    .end local v0    # "btn":Landroid/widget/Button;
    :cond_0
    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method
