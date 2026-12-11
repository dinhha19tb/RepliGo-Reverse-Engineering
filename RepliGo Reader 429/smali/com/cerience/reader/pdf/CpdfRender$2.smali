.class Lcom/cerience/reader/pdf/CpdfRender$2;
.super Ljava/lang/Thread;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/pdf/CpdfRender;->startRefinerThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/pdf/CpdfRender;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    .line 771
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    .line 779
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v9

    monitor-enter v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 780
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bNewCommand:Z

    if-eqz v0, :cond_1

    .line 783
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    const/4 v10, 0x0

    iput-boolean v10, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->bNewCommand:Z

    .line 784
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    const/4 v10, 0x1

    if-ne v0, v10, :cond_2

    .line 785
    monitor-exit v9

    .line 828
    :goto_2
    return-void

    .line 781
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_1

    .line 779
    :catchall_0
    move-exception v0

    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 825
    :catch_0
    move-exception v0

    goto :goto_2

    .line 787
    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v6, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->command:I

    .line 788
    .local v6, "command":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v1, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->pageNum:I

    .line 789
    .local v1, "curPageNum":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v2, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hUserDPI:I

    .line 790
    .local v2, "hUserDPI":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v3, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->hDevDPI:I

    .line 791
    .local v3, "hDevDPI":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v4, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenWidth:I

    .line 792
    .local v4, "screenWidth":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$6(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;

    move-result-object v0

    iget v5, v0, Lcom/cerience/reader/pdf/CpdfRender$PageRefineInfo;->screenHeight:I

    .line 779
    .local v5, "screenHeight":I
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 796
    :try_start_4
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->access$27(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 797
    const/4 v0, 0x3

    if-ne v6, v0, :cond_0

    .line 799
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v0

    iget-object v9, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v9}, Lcom/cerience/reader/pdf/CpdfRender;->access$28(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 800
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/cerience/reader/pdf/CpdfRender;->bRefinePageCancelled:Z

    .line 801
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static/range {v0 .. v5}, Lcom/cerience/reader/pdf/CpdfRender;->access$24(Lcom/cerience/reader/pdf/CpdfRender;IIIII)Z

    move-result v8

    .line 802
    .local v8, "refinedAtLeastOneImage":Z
    if-eqz v8, :cond_0

    .line 803
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v9, 0x9

    invoke-virtual {v0, v9, v1}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_0

    .line 808
    .end local v8    # "refinedAtLeastOneImage":Z
    :catch_1
    move-exception v7

    .line 809
    .local v7, "e":Ljava/lang/OutOfMemoryError;
    :try_start_5
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v9, 0xe

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 810
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 811
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x0

    invoke-static {v0, v9}, Lcom/cerience/reader/pdf/CpdfRender;->access$27(Lcom/cerience/reader/pdf/CpdfRender;I)V

    goto/16 :goto_0

    .line 812
    .end local v7    # "e":Ljava/lang/OutOfMemoryError;
    :catch_2
    move-exception v7

    .line 813
    .local v7, "e":Ljava/lang/Exception;
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x5

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 814
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 815
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x0

    invoke-static {v0, v9}, Lcom/cerience/reader/pdf/CpdfRender;->access$27(Lcom/cerience/reader/pdf/CpdfRender;I)V

    goto/16 :goto_0

    .line 816
    .end local v7    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v7

    .line 817
    .local v7, "e":Ljava/lang/Error;
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x5

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 818
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v0}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 819
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfRender$2;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v9, 0x0

    invoke-static {v0, v9}, Lcom/cerience/reader/pdf/CpdfRender;->access$27(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto/16 :goto_0
.end method
