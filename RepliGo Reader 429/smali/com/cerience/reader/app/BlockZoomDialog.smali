.class public Lcom/cerience/reader/app/BlockZoomDialog;
.super Ljava/lang/Object;
.source "BlockZoomDialog.java"


.method public static show(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)Z
    .locals 14

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;
    move-result-object v0
    if-eqz v0, :no
    iget-boolean v1, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z
    if-eqz v1, :no

    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;
    if-eqz v1, :no
    iget-object v2, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;
    if-eqz v2, :no

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v3
    float-to-int v3, v3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v4
    float-to-int v4, v4
    new-instance v5, Lcom/cerience/reader/render/XYPoint;
    invoke-direct {v5, v3, v4}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V
    invoke-virtual {v1, v5}, Lcom/cerience/reader/render/RenderContext;->getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I
    move-result v13
    if-lez v13, :no

    invoke-virtual {p0, v13, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;
    move-result-object v5
    if-eqz v5, :no
    iget v3, v5, Landroid/graphics/Point;->x:I
    iget v4, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v13}, Lcom/cerience/reader/pdf/CpdfRender;->getReflowBlocks(I)Ljava/util/Vector;
    move-result-object v6
    if-eqz v6, :no
    invoke-virtual {v6}, Ljava/util/Vector;->size()I
    move-result v7
    add-int/lit8 v7, v7, -0x1

:loop
    if-ltz v7, :no
    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Lcom/cerience/reader/blocker/ReflowBlockObj;

    invoke-static {v8, v3, v4}, Lcom/cerience/reader/app/BlockZoomDialog;->contains(Lcom/cerience/reader/blocker/ReflowBlockObj;II)Z
    move-result v9
    if-eqz v9, :next

    iget v10, v8, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I
    invoke-static {v8}, Lcom/cerience/reader/app/BlockZoomDialog;->blockRect(Lcom/cerience/reader/blocker/ReflowBlockObj;)Lcom/cerience/reader/render/XYRect;
    move-result-object v11
    invoke-virtual {p0, v13, v11}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;
    move-result-object v11
    if-eqz v11, :no

    iget-object v12, v1, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;
    if-eqz v12, :no
    invoke-static {v12, v11}, Lcom/cerience/reader/app/BlockZoomDialog;->crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    move-result-object v13
    if-eqz v13, :no

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0, v13, v10}, Lcom/cerience/reader/app/BlockZoomDialog;->showViewer(Landroid/content/Context;Landroid/graphics/Bitmap;I)V
    const/4 v0, 0x1
    return v0

:next
    add-int/lit8 v7, v7, -0x1
    goto :loop

:no
    const/4 v0, 0x0
    return v0
.end method


.method private static contains(Lcom/cerience/reader/blocker/ReflowBlockObj;II)Z
    .locals 4
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I
    const/4 v1, 0x2
    if-eq v0, v1, :bounds
    const/4 v1, 0x3
    if-eq v0, v1, :bounds
    const/4 v0, 0x0
    return v0

:bounds
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I
    if-lt p1, v0, :outside
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I
    if-ge p1, v0, :outside
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    if-lt p2, v0, :outside
    iget v0, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I
    if-ge p2, v0, :outside
    const/4 v0, 0x1
    return v0

:outside
    const/4 v0, 0x0
    return v0
.end method


.method private static blockRect(Lcom/cerience/reader/blocker/ReflowBlockObj;)Lcom/cerience/reader/render/XYRect;
    .locals 5
    new-instance v0, Lcom/cerience/reader/render/XYRect;
    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V
    iget v1, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I
    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I
    iget v1, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I
    iget v1, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I
    iget v2, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I
    sub-int/2addr v1, v2
    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I
    iget v1, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I
    iget v2, p0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    sub-int/2addr v1, v2
    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I
    return-object v0
.end method


.method private static crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 10
    if-eqz p0, :bad
    if-eqz p1, :bad
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    iget v2, p1, Landroid/graphics/Rect;->left:I
    const/4 v3, 0x0
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I
    move-result v2
    iget v3, p1, Landroid/graphics/Rect;->top:I
    const/4 v4, 0x0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I
    move-result v3
    iget v4, p1, Landroid/graphics/Rect;->right:I
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I
    move-result v4
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I
    move-result v5
    sub-int v6, v4, v2
    sub-int v7, v5, v3
    if-lez v6, :bad
    if-lez v7, :bad

    move-object v0, p0
    move v1, v2
    move v2, v3
    move v3, v6
    move v4, v7
    invoke-static/range {v0 .. v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object v8
    return-object v8

:bad
    const/4 v0, 0x0
    return-object v0
.end method


.method private static showViewer(Landroid/content/Context;Landroid/graphics/Bitmap;I)V
    .locals 15
    move-object/from16 v14, p1
    move/from16 v13, p2
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v2, 0x64
    invoke-virtual {v14, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v2
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V
    if-eqz v2, :done

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
    const/4 v2, 0x2
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :done

    const-string v4, "<!doctype html><html><head><meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0, maximum-scale=8.0, user-scalable=yes\"><style>html,body{margin:0;width:100%;height:100%;background:#111;color:#fff;overflow:auto}body{display:flex;flex-direction:column;align-items:center;justify-content:flex-start}#bar{position:sticky;top:0;z-index:2;display:flex;align-items:center;justify-content:center;gap:5px;width:100%;padding:5px;background:#333}button{font-size:14px;padding:6px 9px}label{font-size:12px}#stage{width:100%;height:calc(100vh - 46px);display:flex;align-items:center;justify-content:center;overflow:auto}img{object-fit:contain;transform-origin:center center}</style></head><body><div id=\"bar\"><button onclick=\"rot(0)\">0°</button><button onclick=\"rot(90)\">90°</button><button onclick=\"rot(180)\">180°</button><button onclick=\"rot(270)\">270°</button><label><input id=\"def\" type=\"checkbox\" onchange=\"saveDefault()\">Default</label></div><div id=\"stage\"><img id=\"pic\" src=\"data:image/png;base64,"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v4, "\" /></div><script>var pic=document.getElementById('pic');function rot(d){var stage=document.getElementById('stage');if(d%180===0){pic.style.width='100vw';pic.style.height='calc(100vh - 46px)'}else{pic.style.width='auto';pic.style.height=Math.max(1,stage.clientHeight)+'px'}pic.style.transform='rotate('+d+'deg)';pic.dataset.deg=d;if(document.getElementById('def').checked){try{localStorage.setItem('repligo_media_rotation',String(d))}catch(e){}}}function saveDefault(){if(document.getElementById('def').checked){try{localStorage.setItem('repligo_media_rotation',pic.dataset.deg||'0')}catch(e){}}}try{var d=parseInt(localStorage.getItem('repligo_media_rotation')||'0',10);if([0,90,180,270].indexOf(d)<0)d=0;rot(d)}catch(e){rot(0)}</script></body></html>"
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6

    new-instance v7, Landroid/webkit/WebView;
    invoke-direct {v7, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    const v4, -0xeeeeef
    invoke-virtual {v7, v4}, Landroid/webkit/WebView;->setBackgroundColor(I)V
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v8
    const/4 v4, 0x1
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V
    const/4 v4, 0x0
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V
    const/4 v4, 0x1
    invoke-virtual {v8, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    const-string v8, "https://repligo.local/"
    move-object v9, v6
    const-string v10, "text/html"
    const-string v11, "UTF-8"
    const/4 v12, 0x0
    invoke-virtual/range {v7 .. v12}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Landroid/app/Dialog;
    invoke-direct {v8, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x1
    invoke-virtual {v8, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z
    const/4 v4, 0x1
    invoke-virtual {v8, v4}, Landroid/app/Dialog;->setCancelable(Z)V
    invoke-virtual {v8, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v9, Landroid/widget/LinearLayout;
    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x1
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/LinearLayout;
    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x0
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const v4, -0xddddde
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v11, Landroid/widget/TextView;
    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x3
    if-ne v13, v4, :image_title
    const-string v4, "Table viewer"
    goto :set_label
:image_title
    const-string v4, "Image viewer"
:set_label
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41800000
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextSize(F)V
    const v4, -0x1
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v4, 0x10
    invoke-virtual {v11, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v6, 0x3f800000
    invoke-direct {v12, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Landroid/widget/Button;
    invoke-direct {v11, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "X"
    invoke-virtual {v11, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41a00000
    invoke-virtual {v11, v4}, Landroid/widget/Button;->setTextSize(F)V
    new-instance v12, Lcom/cerience/reader/app/BlockZoomDialog$1;
    invoke-direct {v12, v8}, Lcom/cerience/reader/app/BlockZoomDialog$1;-><init>(Landroid/app/Dialog;)V
    invoke-virtual {v11, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v12, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v12, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v9, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, 0x0
    const/high16 v6, 0x3f800000
    invoke-direct {v12, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v9, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v9
    if-eqz v9, :done
    const/4 v4, -0x1
    invoke-virtual {v9, v4, v4}, Landroid/view/Window;->setLayout(II)V

:done
    return-void
.end method
