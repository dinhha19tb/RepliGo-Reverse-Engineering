.class Lcom/cerience/reader/app/ActionBarPopup$1;
.super Ljava/lang/Object;
.source "ActionBarPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ActionBarPopup;->updateLayout(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ActionBarPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarPopup$1;->this$0:Lcom/cerience/reader/app/ActionBarPopup;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 70
    const/4 v1, 0x2

    new-array v0, v1, [I

    .line 71
    .local v0, "screenLoc":[I
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarPopup$1;->this$0:Lcom/cerience/reader/app/ActionBarPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/RenderView;->getLocationOnScreen([I)V

    .line 72
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarPopup$1;->this$0:Lcom/cerience/reader/app/ActionBarPopup;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarPopup$1;->this$0:Lcom/cerience/reader/app/ActionBarPopup;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarPopup;->getTopPosition()I

    move-result v3

    const/4 v4, -0x1

    iget-object v5, p0, Lcom/cerience/reader/app/ActionBarPopup$1;->this$0:Lcom/cerience/reader/app/ActionBarPopup;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ActionBarPopup;->getAvailableHeight()I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/cerience/reader/app/ActionBarPopup;->update(IIII)V

    .line 73
    return-void
.end method
