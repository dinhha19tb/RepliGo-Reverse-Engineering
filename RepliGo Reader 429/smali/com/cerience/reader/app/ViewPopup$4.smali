.class Lcom/cerience/reader/app/ViewPopup$4;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$4;->this$0:Lcom/cerience/reader/app/ViewPopup;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .prologue
    .line 83
    if-eqz p2, :cond_0

    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$4;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/high16 v1, -0x1000000

    const v2, -0x333334

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->setColorMode(II)V

    .line 85
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$4;->this$0:Lcom/cerience/reader/app/ViewPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/ViewPopup;->access$0(Lcom/cerience/reader/app/ViewPopup;)V

    .line 87
    :cond_0
    return-void
.end method
