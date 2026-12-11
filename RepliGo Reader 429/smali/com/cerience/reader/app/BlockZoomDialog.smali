.class public Lcom/cerience/reader/app/BlockZoomDialog;
.super Ljava/lang/Object;
.source "BlockZoomDialog.java"


# direct methods
.method public static show(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)Z
    .locals 47

    .prologue
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;
    move-result-object v0
    if-eqz v0, :return_false

    iget-boolean v1, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z
    if-eqz v1, :return_false

    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;
    if-eqz v1, :return_false

    iget-object v2, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;
    if-eqz v2, :return_false

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v3
    float-to-int v3, v3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v4
    float-to-int v4, v4

    new-instance v5, Lcom/cerience/reader/render/XYPoint;
    invoke-direct {v5, v3, v4}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V
    invoke-virtual {v1, v5}, Lcom/cerience/reader/render/RenderContext;->getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I
    move-result v5
    if-lez v5, :return_false

    invoke-virtual {p0, v5, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;
    move-result-object v6
    if-eqz v6, :return_false

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getReflowBlocks(I)Ljava/util/Vector;
    move-result-object v8
    if-eqz v8, :return_false

    invoke-virtual {v8}, Ljava/util/Vector;->size()I
    move-result v9
    add-int/lit8 v9, v9, -0x1

    iget v13, v6, Landroid/graphics/Point;->x:I
    iget v14, v6, Landroid/graphics/Point;->y:I

:loop_blocks
    if-ltz v9, :return_false
    invoke-virtual {v8, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Lcom/cerience/reader/blocker/ReflowBlockObj;

    iget v11, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I
    const/4 v12, 0x2
    if-eq v11, v12, :check_block_bounds
    const/4 v12, 0x3
    if-ne v11, v12, :block_next

:check_block_bounds
    iget v15, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I
    iget v16, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    iget v17, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I
    iget v18, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    if-lt v13, v15, :block_next
    if-ge v13, v17, :block_next
    if-lt v14, v16, :block_next
    if-ge v14, v18, :block_next

    sub-int v19, v17, v15
    sub-int v20, v18, v16
    if-lez v19, :block_next
    if-lez v20, :block_next

    new-instance v21, Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {v21 .. v21}, Lcom/cerience/reader/render/XYRect;-><init>()V
    iput v15, v21, Lcom/cerience/reader/render/XYRect;->x:I
    iput v16, v21, Lcom/cerience/reader/render/XYRect;->y:I
    iput v19, v21, Lcom/cerience/reader/render/XYRect;->width:I
    iput v20, v21, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-virtual {p0, v5, v21}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;
    move-result-object v22
    if-eqz v22, :return_false

    iget-object v23, v1, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;
    if-eqz v23, :return_false

    invoke-virtual {v23}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v24
    invoke-virtual {v23}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v25

    const/16 v12, 0xc
    iget v26, v22, Landroid/graphics/Rect;->left:I
    sub-int/2addr v26, v12
    const/4 v27, 0x0
    invoke-static {v26, v27}, Ljava/lang/Math;->max(II)I
    move-result v26

    iget v27, v22, Landroid/graphics/Rect;->top:I
    sub-int/2addr v27, v12
    const/4 v28, 0x0
    invoke-static {v27, v28}, Ljava/lang/Math;->max(II)I
    move-result v27

    iget v28, v22, Landroid/graphics/Rect;->right:I
    add-int/2addr v28, v12
    invoke-static {v28, v24}, Ljava/lang/Math;->min(II)I
    move-result v28

    iget v29, v22, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v29, v12
    invoke-static {v29, v25}, Ljava/lang/Math;->min(II)I
    move-result v29

    sub-int v30, v28, v26
    sub-int v31, v29, v27
    if-lez v30, :return_false
    if-lez v31, :return_false

    invoke-static {v23, v26, v27, v30, v31}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object v32
    if-eqz v32, :return_false

    new-instance v33, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v33}, Ljava/io/ByteArrayOutputStream;-><init>()V
    sget-object v34, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v12, 0x64
    invoke-virtual {v32, v34, v12, v33}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v35
    invoke-virtual {v32}, Landroid/graphics/Bitmap;->recycle()V
    if-eqz v35, :return_false

    invoke-virtual {v33}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v36
    const/4 v12, 0x2
    invoke-static {v36, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v37
    if-eqz v37, :return_false

    const-string v38, "<!doctype html><html><head><meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, maximum-scale=8.0, user-scalable=yes\"><style>html,body{margin:0;width:100%;height:100%;background:#111;overflow:auto}body{display:flex;align-items:center;justify-content:center}img{width:100%;height:auto;object-fit:contain}</style></head><body><img src=\"data:image/png;base64,"
    new-instance v39, Ljava/lang/StringBuilder;
    invoke-direct {v39, v38}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v39, v37}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v39
    const-string v38, "\" /></body></html>"
    invoke-virtual {v39, v38}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v39
    invoke-virtual {v39}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v39

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;
    move-result-object v40
    new-instance v41, Landroid/webkit/WebView;
    invoke-direct {v41, v40}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    const v12, -0xeeeeef
    invoke-virtual {v41, v12}, Landroid/webkit/WebView;->setBackgroundColor(I)V
    invoke-virtual {v41}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v42
    const/4 v12, 0x1
    invoke-virtual {v42, v12}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V
    invoke-virtual {v42, v12}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V
    const/4 v12, 0x0
    invoke-virtual {v42, v12}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V
    const/4 v12, 0x1
    invoke-virtual {v42, v12}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V
    invoke-virtual {v42, v12}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    const/4 v43, 0x0
    const-string v44, "text/html"
    const-string v45, "UTF-8"
    invoke-virtual {v41, v43, v39, v44, v45, v43}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v43, Landroid/app/Dialog;
    invoke-direct {v43, v40}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    const/4 v12, 0x1
    invoke-virtual {v43, v12}, Landroid/app/Dialog;->setCancelable(Z)V
    invoke-virtual {v43, v12}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
    const/4 v12, 0x3
    if-ne v11, v12, :image_title
    const-string v44, "Table viewer - pinch to zoom"
    goto :set_dialog_title

:image_title
    const-string v44, "Image viewer - pinch to zoom"

:set_dialog_title
    invoke-virtual {v43, v44}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V
    invoke-virtual {v43, v41}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
    invoke-virtual {v43}, Landroid/app/Dialog;->show()V
    invoke-virtual {v43}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v45
    if-eqz v45, :return_true
    const/4 v12, -0x1
    invoke-virtual {v45, v12, v12}, Landroid/view/Window;->setLayout(II)V

:return_true
    const/4 v0, 0x1
    return v0

:block_next
    add-int/lit8 v9, v9, -0x1
    goto :loop_blocks

:return_false
    const/4 v0, 0x0
    return v0
.end method
