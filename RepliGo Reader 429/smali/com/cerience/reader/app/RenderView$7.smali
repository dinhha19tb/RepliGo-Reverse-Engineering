.class Lcom/cerience/reader/app/RenderView$7;
.super Ljava/lang/Thread;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->loadDoc(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private final synthetic val$password:Ljava/lang/String;

.field private final synthetic val$pathName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    iput-object p2, p0, Lcom/cerience/reader/app/RenderView$7;->val$pathName:Ljava/lang/String;

    iput-object p3, p0, Lcom/cerience/reader/app/RenderView$7;->val$password:Ljava/lang/String;

    .line 1501
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v6, -0x1

    .line 1503
    const/4 v1, -0x1

    .line 1504
    .local v1, "err":I
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iput-boolean v3, v2, Lcom/cerience/reader/app/RenderState;->docError:Z

    .line 1507
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    .line 1508
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->val$pathName:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 1509
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$7;->val$pathName:Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$7;->val$password:Ljava/lang/String;

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v5}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->loadFile(Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/render/PDFObserver;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/BadCatalogException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/cerience/reader/pdf/DamagedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/cerience/reader/pdf/EncryptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/cerience/reader/pdf/OpenFileException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1541
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    .line 1546
    :cond_0
    :goto_1
    return-void

    .line 1514
    :cond_1
    const v1, 0x7f040048

    goto :goto_0

    .line 1516
    :catch_0
    move-exception v0

    .line 1517
    .local v0, "e":Lcom/cerience/reader/pdf/BadCatalogException;
    const v1, 0x7f040034

    .line 1541
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto :goto_1

    .line 1518
    .end local v0    # "e":Lcom/cerience/reader/pdf/BadCatalogException;
    :catch_1
    move-exception v0

    .line 1519
    .local v0, "e":Lcom/cerience/reader/pdf/DamagedException;
    const v1, 0x7f04003a

    .line 1541
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto :goto_1

    .line 1520
    .end local v0    # "e":Lcom/cerience/reader/pdf/DamagedException;
    :catch_2
    move-exception v0

    .line 1521
    .local v0, "e":Lcom/cerience/reader/pdf/EncryptedException;
    :try_start_1
    sget-boolean v2, Lcom/cerience/reader/pdf/PDFError;->nonStandardSecurityHandler:Z

    if-eqz v2, :cond_2

    .line 1522
    const v1, 0x7f040043

    .line 1523
    const/4 v2, 0x0

    sput-boolean v2, Lcom/cerience/reader/pdf/PDFError;->nonStandardSecurityHandler:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1541
    :goto_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto :goto_1

    .line 1525
    :cond_2
    :try_start_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1540
    .end local v0    # "e":Lcom/cerience/reader/pdf/EncryptedException;
    :catchall_0
    move-exception v2

    .line 1541
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_3

    .line 1543
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v3, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    .line 1545
    :cond_3
    throw v2

    .line 1527
    :catch_3
    move-exception v0

    .line 1528
    .local v0, "e":Lcom/cerience/reader/pdf/OpenFileException;
    const v1, 0x7f040044

    .line 1541
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto/16 :goto_1

    .line 1529
    .end local v0    # "e":Lcom/cerience/reader/pdf/OpenFileException;
    :catch_4
    move-exception v0

    .line 1535
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v2, :cond_4

    .line 1536
    const v1, 0x7f040047

    .line 1541
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto/16 :goto_1

    .line 1538
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_5
    move-exception v0

    .line 1539
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    const v1, 0x7f040048

    .line 1541
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8}, Lcom/cerience/reader/app/RenderView;->access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V

    .line 1542
    if-eq v1, v6, :cond_0

    .line 1543
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$7;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v2, v7, v1}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto/16 :goto_1
.end method
