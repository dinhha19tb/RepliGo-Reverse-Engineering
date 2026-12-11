.class Lcom/cerience/reader/app/RenderView$8;
.super Ljava/lang/Thread;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->calcLinks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 3155
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 3159
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getLinkRects(ZI)Ljava/util/Vector;

    move-result-object v0

    .line 3160
    .local v0, "tempRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$32(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderView$LinkRects;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/RenderView$LinkRects;->setRects(Ljava/util/Vector;)V

    .line 3163
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$32(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderView$LinkRects;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 3164
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    const/16 v2, 0x12

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    .line 3165
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageLinkRected:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3172
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1, v4}, Lcom/cerience/reader/app/RenderView;->access$31(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 3174
    .end local v0    # "tempRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    :goto_0
    return-void

    .line 3166
    :catch_0
    move-exception v1

    .line 3172
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1, v4}, Lcom/cerience/reader/app/RenderView;->access$31(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    goto :goto_0

    .line 3170
    :catch_1
    move-exception v1

    .line 3172
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1, v4}, Lcom/cerience/reader/app/RenderView;->access$31(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    goto :goto_0

    .line 3171
    :catchall_0
    move-exception v1

    .line 3172
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$8;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v4}, Lcom/cerience/reader/app/RenderView;->access$31(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 3173
    throw v1
.end method
