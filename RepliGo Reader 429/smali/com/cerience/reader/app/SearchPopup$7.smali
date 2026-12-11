.class Lcom/cerience/reader/app/SearchPopup$7;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$7;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    .line 151
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/16 v1, 0x54

    if-ne p2, v1, :cond_0

    .line 153
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$7;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v1}, Lcom/cerience/reader/app/SearchPopup;->dismiss()V

    .line 156
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
