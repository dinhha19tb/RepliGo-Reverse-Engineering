.class Lcom/cerience/reader/app/RenderView$ScaleListener$1;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView$ScaleListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/RenderView$ScaleListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView$ScaleListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$ScaleListener$1;->this$1:Lcom/cerience/reader/app/RenderView$ScaleListener;

    .line 5745
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 5748
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$ScaleListener$1;->this$1:Lcom/cerience/reader/app/RenderView$ScaleListener;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView$ScaleListener;->access$1(Lcom/cerience/reader/app/RenderView$ScaleListener;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 5749
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$ScaleListener$1;->this$1:Lcom/cerience/reader/app/RenderView$ScaleListener;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView$ScaleListener;->access$1(Lcom/cerience/reader/app/RenderView$ScaleListener;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5750
    return-void
.end method
