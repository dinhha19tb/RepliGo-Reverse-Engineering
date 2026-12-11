.class Lcom/cerience/reader/pdf/CpdfRender$3;
.super Ljava/lang/Thread;
.source "CpdfRender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/pdf/CpdfRender;->startBlockerThread()V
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
    iput-object p1, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    .line 887
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 893
    :cond_0
    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v4

    monitor-enter v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 894
    :goto_1
    :try_start_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    iget-boolean v3, v3, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bNewCommand:Z

    if-eqz v3, :cond_1

    .line 897
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    const/4 v5, 0x0

    iput-boolean v5, v3, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->bNewCommand:Z

    .line 898
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_2

    .line 899
    monitor-exit v4

    .line 942
    :goto_2
    return-void

    .line 895
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V

    goto :goto_1

    .line 893
    :catchall_0
    move-exception v3

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 939
    :catch_0
    move-exception v3

    goto :goto_2

    .line 901
    :cond_2
    :try_start_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    iget v0, v3, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->command:I

    .line 902
    .local v0, "command":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$29(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;

    move-result-object v3

    iget v1, v3, Lcom/cerience/reader/pdf/CpdfRender$PageBlockInfo;->pageNum:I

    .line 893
    .local v1, "curPageNum":I
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 906
    :try_start_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender;->access$30(Lcom/cerience/reader/pdf/CpdfRender;I)V

    .line 907
    const/4 v3, 0x3

    if-ne v0, v3, :cond_0

    .line 909
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$31(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->getObjs(I)Ljava/util/Vector;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 910
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    .line 911
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageBlocks(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 912
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v4, 0xa

    invoke-virtual {v3, v4, v1}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 915
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v3, v3, Lcom/cerience/reader/pdf/CpdfRender;->bBlockPageCancelled:Z

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$12(Lcom/cerience/reader/pdf/CpdfRender;)I

    move-result v3

    if-ne v1, v3, :cond_0

    .line 917
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender;->access$25(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_0

    .line 922
    :catch_1
    move-exception v2

    .line 923
    .local v2, "e":Ljava/lang/OutOfMemoryError;
    :try_start_5
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v4, 0xe

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 924
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 925
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$30(Lcom/cerience/reader/pdf/CpdfRender;I)V

    goto/16 :goto_0

    .line 926
    .end local v2    # "e":Ljava/lang/OutOfMemoryError;
    :catch_2
    move-exception v2

    .line 927
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 928
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 929
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$30(Lcom/cerience/reader/pdf/CpdfRender;I)V

    goto/16 :goto_0

    .line 930
    .end local v2    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v2

    .line 931
    .local v2, "e":Ljava/lang/Error;
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->pdfUpdate(II)V

    .line 932
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-static {v3}, Lcom/cerience/reader/pdf/CpdfRender;->access$7(Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/pdf/CpdfRender$PageCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/CpdfRender$PageCache;->setPageError(I)V

    .line 933
    iget-object v3, p0, Lcom/cerience/reader/pdf/CpdfRender$3;->this$0:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->access$30(Lcom/cerience/reader/pdf/CpdfRender;I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto/16 :goto_0
.end method
