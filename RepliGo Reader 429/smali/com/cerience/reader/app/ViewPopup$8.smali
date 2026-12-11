.class Lcom/cerience/reader/app/ViewPopup$8;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ViewPopup;->updateLayout(Lcom/cerience/reader/app/ActionBarHelper;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ViewPopup;

.field private final synthetic val$actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

.field private final synthetic val$anchorId:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ViewPopup;Lcom/cerience/reader/app/ActionBarHelper;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$8;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iput-object p2, p0, Lcom/cerience/reader/app/ViewPopup$8;->val$actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    iput p3, p0, Lcom/cerience/reader/app/ViewPopup$8;->val$anchorId:I

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, -0x1

    .line 205
    iget-object v2, p0, Lcom/cerience/reader/app/ViewPopup$8;->val$actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    iget v3, p0, Lcom/cerience/reader/app/ViewPopup$8;->val$anchorId:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/ActionBarHelper;->findActionItem(I)Landroid/widget/ImageButton;

    move-result-object v0

    .line 206
    .local v0, "anchor":Landroid/view/View;
    const/4 v2, 0x2

    new-array v1, v2, [I

    .line 207
    .local v1, "screenLoc":[I
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 208
    iget-object v2, p0, Lcom/cerience/reader/app/ViewPopup$8;->this$0:Lcom/cerience/reader/app/ViewPopup;

    const/4 v3, 0x0

    aget v3, v1, v3

    iget-object v4, p0, Lcom/cerience/reader/app/ViewPopup$8;->this$0:Lcom/cerience/reader/app/ViewPopup;

    invoke-virtual {v4}, Lcom/cerience/reader/app/ViewPopup;->getTopPosition()I

    move-result v4

    invoke-virtual {v2, v3, v4, v5, v5}, Lcom/cerience/reader/app/ViewPopup;->update(IIII)V

    .line 209
    return-void
.end method
