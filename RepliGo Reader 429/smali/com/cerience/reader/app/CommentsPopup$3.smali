.class Lcom/cerience/reader/app/CommentsPopup$3;
.super Ljava/lang/Thread;
.source "CommentsPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/CommentsPopup;->startLoading()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    .line 124
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/CommentsPopup$3;)Lcom/cerience/reader/app/CommentsPopup;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 127
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v3, v3, Lcom/cerience/reader/app/CommentsPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v0

    .line 128
    .local v0, "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/CommentsPopup;->access$2(Lcom/cerience/reader/app/CommentsPopup;)I

    move-result v1

    .local v1, "pageNum":I
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget v3, v3, Lcom/cerience/reader/app/CommentsPopup;->totalPages:I

    if-gt v1, v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/CommentsPopup;->access$3(Lcom/cerience/reader/app/CommentsPopup;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 148
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/cerience/reader/app/CommentsPopup;->access$7(Lcom/cerience/reader/app/CommentsPopup;Ljava/lang/Thread;)V

    .line 149
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/CommentsPopup;->access$4(Lcom/cerience/reader/app/CommentsPopup;)V

    .line 150
    return-void

    .line 129
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/CommentsPopup;->access$4(Lcom/cerience/reader/app/CommentsPopup;)V

    .line 131
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v2

    .line 132
    .local v2, "pageResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/CommentsPopup;->access$3(Lcom/cerience/reader/app/CommentsPopup;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 133
    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup$3;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v3, v3, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    new-instance v4, Lcom/cerience/reader/app/CommentsPopup$3$1;

    invoke-direct {v4, p0, v2}, Lcom/cerience/reader/app/CommentsPopup$3$1;-><init>(Lcom/cerience/reader/app/CommentsPopup$3;Ljava/util/Vector;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 128
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
