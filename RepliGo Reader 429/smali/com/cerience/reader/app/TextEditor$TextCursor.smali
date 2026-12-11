.class Lcom/cerience/reader/app/TextEditor$TextCursor;
.super Ljava/lang/Object;
.source "TextEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/TextEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextCursor"
.end annotation


# instance fields
.field private cursorHandler:Landroid/os/Handler;

.field private cursorOn:Z

.field private cursorTask:Ljava/lang/Runnable;

.field private editor:Lcom/cerience/reader/app/TextEditor;

.field private luminance:I

.field final synthetic this$0:Lcom/cerience/reader/app/TextEditor;

.field private visDevRect:Lcom/cerience/reader/render/XYRect;

.field private widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/TextEditor;Lcom/cerience/reader/app/TextEditor;)V
    .locals 1
    .param p2, "editor"    # Lcom/cerience/reader/app/TextEditor;

    .prologue
    .line 882
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 875
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorHandler:Landroid/os/Handler;

    .line 883
    iput-object p2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    .line 884
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TextEditor$TextCursor;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 875
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorHandler:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method calcDevRect()V
    .locals 9

    .prologue
    const/4 v5, 0x0

    .line 937
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v6

    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/TextEditor;->access$3(Lcom/cerience/reader/app/TextEditor;)I

    move-result v4

    const/4 v7, -0x1

    if-ne v4, v7, :cond_1

    move v4, v5

    :goto_0
    invoke-interface {v6, v4}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getCharRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    .line 938
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/TextEditor;->access$3(Lcom/cerience/reader/app/TextEditor;)I

    move-result v4

    rem-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_0

    .line 939
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v7, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v7, v7, -0x1

    add-int/2addr v6, v7

    iput v6, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 940
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    .line 941
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/TextEditor;->access$0(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/TextEditor$TextEditorCallback;

    move-result-object v4

    invoke-interface {v4}, Lcom/cerience/reader/app/TextEditor$TextEditorCallback;->getFontHeight()I

    move-result v1

    .line 942
    .local v1, "cursorHeight":I
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v6, v1, v6

    div-int/lit8 v6, v6, 0x2

    add-int v2, v4, v6

    .line 943
    .local v2, "y1":I
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/cpdf/TextRenderer;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 944
    .local v0, "clipRect":Lcom/cerience/reader/render/XYRect;
    add-int v4, v2, v1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 945
    .local v3, "y2":I
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 946
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iput v2, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 947
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    sub-int v6, v3, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v4, Lcom/cerience/reader/render/XYRect;->height:I

    .line 950
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget-object v6, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 951
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/TextEditor$TextCursor;->invalidate(Z)V

    .line 952
    return-void

    .line 937
    .end local v0    # "clipRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "cursorHeight":I
    .end local v2    # "y1":I
    .end local v3    # "y2":I
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4}, Lcom/cerience/reader/app/TextEditor;->access$3(Lcom/cerience/reader/app/TextEditor;)I

    move-result v4

    goto/16 :goto_0
.end method

.method protected calcLuminance()I
    .locals 9

    .prologue
    .line 977
    const/4 v3, 0x0

    .line 978
    .local v3, "invert":Z
    iget-object v7, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v7

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 980
    .local v1, "color":I
    if-nez v1, :cond_0

    .line 982
    iget-object v7, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v7

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 983
    const/4 v3, 0x1

    .line 986
    :cond_0
    shr-int/lit8 v7, v1, 0x10

    and-int/lit16 v5, v7, 0xff

    .line 987
    .local v5, "red":I
    shr-int/lit8 v7, v1, 0x8

    and-int/lit16 v2, v7, 0xff

    .line 988
    .local v2, "green":I
    and-int/lit16 v0, v1, 0xff

    .line 993
    .local v0, "blue":I
    mul-int v7, v5, v5

    mul-int/lit16 v7, v7, 0xf1

    div-int/lit16 v7, v7, 0x3e8

    mul-int v8, v2, v2

    mul-int/lit16 v8, v8, 0x2b3

    div-int/lit16 v8, v8, 0x3e8

    add-int/2addr v7, v8

    mul-int v8, v0, v0

    mul-int/lit8 v8, v8, 0x44

    div-int/lit16 v8, v8, 0x3e8

    add-int/2addr v7, v8

    int-to-float v6, v7

    .line 994
    .local v6, "value":F
    invoke-static {v6}, Landroid/util/FloatMath;->sqrt(F)F

    move-result v7

    float-to-int v4, v7

    .line 995
    .local v4, "lum":I
    if-eqz v3, :cond_1

    rsub-int v4, v4, 0xff

    .end local v4    # "lum":I
    :cond_1
    return v4
.end method

.method draw(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 955
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$4(Lcom/cerience/reader/app/TextEditor;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    if-eqz v0, :cond_0

    .line 957
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 958
    .local v5, "paint":Landroid/graphics/Paint;
    iget v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->luminance:I

    const/16 v1, 0x82

    if-ge v0, v1, :cond_1

    .line 959
    const v0, -0x333334

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 961
    :goto_0
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 962
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v1}, Lcom/cerience/reader/app/TextEditor;->access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, v1, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v1, v1

    div-float v8, v0, v1

    .line 963
    .local v8, "scale":F
    const/high16 v0, 0x40400000    # 3.0f

    const v1, 0x3f4ccccd    # 0.8f

    add-float/2addr v1, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 964
    .local v9, "strokeWidth":F
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 966
    float-to-int v0, v9

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 967
    .local v7, "halfWidth":I
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/TextEditor;->access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->visDevRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v6

    .line 968
    .local v6, "cursorR":Landroid/graphics/Rect;
    iget v0, v6, Landroid/graphics/Rect;->left:I

    add-int v10, v0, v7

    .line 969
    .local v10, "x":I
    int-to-float v1, v10

    iget v0, v6, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    int-to-float v3, v10

    iget v0, v6, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 971
    .end local v5    # "paint":Landroid/graphics/Paint;
    .end local v6    # "cursorR":Landroid/graphics/Rect;
    .end local v7    # "halfWidth":I
    .end local v8    # "scale":F
    .end local v9    # "strokeWidth":F
    .end local v10    # "x":I
    :cond_0
    return-void

    .line 960
    .restart local v5    # "paint":Landroid/graphics/Paint;
    :cond_1
    const/high16 v0, -0x1000000

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0
.end method

.method invalidate(Z)V
    .locals 4
    .param p1, "isKeyPress"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 912
    iget-boolean v3, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v3}, Lcom/cerience/reader/app/TextEditor;->isTyping()Z

    move-result v3

    if-nez v3, :cond_2

    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v3}, Lcom/cerience/reader/app/TextEditor;->isTyping()Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez p1, :cond_2

    move v0, v1

    .line 913
    .local v0, "redraw":Z
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v3}, Lcom/cerience/reader/app/TextEditor;->isTyping()Z

    move-result v3

    or-int/2addr v3, p1

    if-eqz v3, :cond_3

    .line 914
    iput-boolean v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    .line 916
    :goto_1
    if-eqz v0, :cond_1

    .line 918
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->this$0:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v2}, Lcom/cerience/reader/app/TextEditor;->access$2(Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/RenderView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 920
    iget-boolean v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    if-eqz v2, :cond_1

    .line 921
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v2}, Lcom/cerience/reader/app/TextEditor;->checkKeyboardVisibility()V

    .line 933
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/TextEditor;->setTyping(Z)V

    .line 934
    return-void

    .end local v0    # "redraw":Z
    :cond_2
    move v0, v2

    .line 912
    goto :goto_0

    .line 915
    .restart local v0    # "redraw":Z
    :cond_3
    iget-boolean v3, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    if-eqz v3, :cond_4

    move v2, v1

    :cond_4
    iput-boolean v2, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorOn:Z

    goto :goto_1
.end method

.method setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 1
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 905
    iput-object p1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 906
    invoke-virtual {p0}, Lcom/cerience/reader/app/TextEditor$TextCursor;->calcLuminance()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->luminance:I

    .line 907
    return-void
.end method

.method start(I)V
    .locals 4
    .param p1, "startdelay"    # I

    .prologue
    .line 887
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 888
    new-instance v0, Lcom/cerience/reader/app/TextEditor$TextCursor$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/TextEditor$TextCursor$1;-><init>(Lcom/cerience/reader/app/TextEditor$TextCursor;)V

    iput-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    .line 895
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 896
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 897
    return-void
.end method

.method stop()V
    .locals 2

    .prologue
    .line 900
    iget-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 901
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/TextEditor$TextCursor;->cursorTask:Ljava/lang/Runnable;

    .line 902
    return-void
.end method
