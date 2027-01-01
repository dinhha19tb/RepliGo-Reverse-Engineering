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

    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 2

    const v0, 0x7f070066
    if-ne p2, v0, :check_reflow

    const/4 v1, 0x0
    invoke-static {v1}, Lcom/cerience/reader/blocker/TableReflowBuilder;->setTableZoomOnly(Z)V
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;
    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V
    return-void

:check_reflow
    const v0, 0x7f070067
    if-ne p2, v0, :check_table_zoom

    const/4 v1, 0x0
    invoke-static {v1}, Lcom/cerience/reader/blocker/TableReflowBuilder;->setTableZoomOnly(Z)V
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;
    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V
    return-void

:check_table_zoom
    const v0, 0x7f0700a7
    if-ne p2, v0, :done

    const/4 v1, 0x1
    invoke-static {v1}, Lcom/cerience/reader/blocker/TableReflowBuilder;->setTableZoomOnly(Z)V
    iget-object v0, p0, Lcom/cerience/reader/app/ViewPopup$1;->this$0:Lcom/cerience/reader/app/ViewPopup;
    iget-object v0, v0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V

:done
    return-void
.end method
