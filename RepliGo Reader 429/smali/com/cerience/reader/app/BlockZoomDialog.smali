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

    const-string v4, "<!doctype html><html><head><meta name=\"viewport\" content=\"width=device-width, initial-scale=1, maximum-scale=8, user-scalable=yes\"><style>*{box-sizing:border-box}html,body{margin:0;width:100%;height:100%;overflow:hidden;background:#111;color:#fff}body{display:flex;flex-direction:column}#bar{height:48px;min-height:48px;width:100%;display:flex;align-items:center;gap:3px;padding:3px 5px;background:#292929;white-space:nowrap;overflow:hidden}#title{flex:1;min-width:0;font-size:14px;overflow:hidden;text-overflow:ellipsis}button{height:27px;min-width:25px;padding:2px 3px;font-size:10px;margin:0;flex:none}button.angle{min-width:25px}button.active{font-weight:700;background:#666!important;color:#fff!important;border:2px solid #aaa;box-shadow:inset 0 0 0 1px #444}button#def{min-width:48px;padding:2px 5px;font-size:10px}#stage{flex:1;min-height:0;width:100%;display:block;overflow:auto;position:relative;overflow-anchor:none}#frame{position:relative;flex:none;margin:0 auto}img{position:absolute;left:50%;top:50%;display:block;max-width:none;transform-origin:center center}</style></head><body><div id=\"bar\"><span id=\"title\">"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/16 v4, 0x3
    if-ne v13, v4, :imageTitle
    const-string v4, "Table"
    goto :appendTitle
:imageTitle
    const-string v4, "Image"
:appendTitle
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v4, "</span><button class=\"angle\" id=\"a0\" onclick=\"rot(0)\">0°</button><button class=\"angle\" id=\"a90\" onclick=\"rot(90)\">90°</button><button class=\"angle\" id=\"a180\" onclick=\"rot(180)\">180°</button><button class=\"angle\" id=\"a270\" onclick=\"rot(270)\">270°</button><button id=\"def\" onclick=\"saveDefault()\">Default</button><button onclick=\"changeZoom(0.8)\">−</button><button onclick=\"changeZoom(1.25)\">+</button><button onclick=\"RepliGo.close()\">X</button></div><div id=\"stage\"><div id=\"frame\"><img id=\"pic\" src=\"data:image/png;base64,"
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v4, "\" /></div></div><script>var pic=document.getElementById('pic'),frame=document.getElementById('frame'),zoom=1;function fit(d){var s=document.getElementById('stage'),w=pic.naturalWidth,h=pic.naturalHeight;if(!w||!h)return;var rotated=d%180!==0,rw=rotated?h:w,rh=rotated?w:h;var scale=(rotated?s.clientHeight/rh:Math.min(s.clientWidth/rw,s.clientHeight/rh))*zoom;var iw=w*scale,ih=h*scale,fw=rw*scale,fh=rh*scale;frame.style.width=fw+'px';frame.style.height=fh+'px';frame.style.marginLeft=Math.max(0,(s.clientWidth-fw)/2)+'px';frame.style.marginRight='0';pic.style.width=iw+'px';pic.style.height=ih+'px';pic.style.left='50%';pic.style.top='50%';pic.style.transform='translate(-50%,-50%) rotate('+d+'deg)';}function updateButtons(){var d=parseInt(pic.dataset.deg||'0',10)||0;[0,90,180,270].forEach(function(a){var b=document.getElementById('a'+a);if(b)b.classList.toggle('active',a===d)});var def=-1;try{def=RotationPrefs.getRotation()}catch(e){}if(def!==0&&def!==90&&def!==180&&def!==270){try{def=parseInt(localStorage.getItem('repligo_media_rotation')||'0',10)||0}catch(e){def=0}}document.getElementById('def').classList.toggle('active',d===def)}function changeZoom(f){zoom=Math.max(0.2,Math.min(5,zoom*f));fit(parseInt(pic.dataset.deg||'0',10))}function rot(d,save){d=((Number(d)||0)%360+360)%360;if(d!==0&&d!==90&&d!==180&&d!==270)d=0;zoom=1;pic.dataset.deg=String(d);var s=document.getElementById('stage');fit(d);function reset(){fit(d);s.scrollTop=0;s.scrollLeft=(d===90)?s.scrollWidth-s.clientWidth:0;}reset();requestAnimationFrame(function(){reset();requestAnimationFrame(reset)});updateButtons()}function saveDefault(){var d=parseInt(pic.dataset.deg||'0',10)||0;try{localStorage.setItem('repligo_media_rotation',String(d));RotationPrefs.saveRotation(d)}catch(e){}updateButtons()}function initViewer(){var d=-1;try{d=RotationPrefs.getRotation()}catch(e){}if(d!==0&&d!==90&&d!==180&&d!==270){try{d=parseInt(localStorage.getItem('repligo_media_rotation')||'0',10)||0}catch(e){d=0}}rot(d,false);updateButtons()}pic.onload=initViewer;if(pic.complete&&pic.naturalWidth>0)initViewer();window.onresize=function(){var d=parseInt(pic.dataset.deg||'0',10)||0;fit(d)};</script></body></html>"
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

    new-instance v14, Landroid/app/Dialog;
    invoke-direct {v14, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V
    new-instance v4, Lcom/cerience/reader/app/BlockZoomDialog$2;
    invoke-direct {v4, v14}, Lcom/cerience/reader/app/BlockZoomDialog$2;-><init>(Landroid/app/Dialog;)V
    const-string v5, "RepliGo"
    invoke-virtual {v7, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v4, Lcom/cerience/reader/app/BlockZoomDialog$3;
    invoke-direct {v4, p0}, Lcom/cerience/reader/app/BlockZoomDialog$3;-><init>(Landroid/content/Context;)V
    const-string v5, "RotationPrefs"
    invoke-virtual {v7, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v8, "https://repligo.local/"
    move-object v9, v6
    const-string v10, "text/html"
    const-string v11, "UTF-8"
    const/4 v12, 0x0
    invoke-virtual/range {v7 .. v12}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    const/4 v4, 0x1
    invoke-virtual {v14, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z
    const/4 v4, 0x1
    invoke-virtual {v14, v4}, Landroid/app/Dialog;->setCancelable(Z)V
    invoke-virtual {v14, v4}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v9, Landroid/widget/LinearLayout;
    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x1
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, 0x0
    const/high16 v6, 0x3f800000
    invoke-direct {v12, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v9, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
    invoke-virtual {v14}, Landroid/app/Dialog;->show()V
    invoke-virtual {v14}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object v9
    if-eqz v9, :done
    const/4 v4, -0x1
    invoke-virtual {v9, v4, v4}, Landroid/view/Window;->setLayout(II)V

:done
    return-void
.end method
