.class Lcom/cerience/reader/app/RenderView$6;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$pageNum:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$6;->this$0:Lcom/cerience/reader/app/RenderView;

    iput p2, p0, Lcom/cerience/reader/app/RenderView$6;->val$pageNum:I

    .line 1411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 1414
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$6;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$6;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, p0, Lcom/cerience/reader/app/RenderView$6;->val$pageNum:I

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->performZoom(Lcom/cerience/reader/render/XYRect;)V

    .line 1415
    return-void
.end method
