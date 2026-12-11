.class Lcom/cerience/reader/app/OverlayBars$1$1;
.super Ljava/lang/Object;
.source "OverlayBars.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/OverlayBars$1;->onAnimationEnd(Landroid/view/animation/Animation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/OverlayBars$1;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/OverlayBars$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/OverlayBars$1$1;->this$1:Lcom/cerience/reader/app/OverlayBars$1;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 112
    iget-object v1, p0, Lcom/cerience/reader/app/OverlayBars$1$1;->this$1:Lcom/cerience/reader/app/OverlayBars$1;

    invoke-static {v1}, Lcom/cerience/reader/app/OverlayBars$1;->access$0(Lcom/cerience/reader/app/OverlayBars$1;)Lcom/cerience/reader/app/OverlayBars;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/OverlayBars;->access$1(Lcom/cerience/reader/app/OverlayBars;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    .line 113
    .local v0, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_0

    .line 114
    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->setThumbnailArray([I)V

    .line 116
    :cond_0
    return-void
.end method
