.class Lcom/cerience/reader/app/ViewPopup$1;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ViewPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ViewPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ViewPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 2
    .param p1, "group"    # Landroid/widget/RadioGroup;
    .param p2, "checkedId"    # I

    .prologue
    .line 48
    const v0, 0x7f070066

    if-ne p2, v0, :cond_0

    .line 49
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V

    .line 53
    :goto_0
    return-void

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V

    goto :goto_0
.end method
