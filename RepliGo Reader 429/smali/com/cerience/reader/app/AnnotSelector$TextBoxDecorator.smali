.class public Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TextBoxDecorator"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$HiddenEditText;,
        Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;
    }
.end annotation


# instance fields
.field editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

.field hardKeyboardHidden:I

.field moved:Z

.field orientation:I

.field prevScreenPt:Landroid/graphics/PointF;

.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;

.field touchCount:I

.field zooming:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V
    .locals 3
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .param p4, "activate"    # Z

    .prologue
    const/4 v2, 0x0

    .line 1018
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 1019
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 1020
    new-instance v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    check-cast p3, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .end local p3    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-direct {v1, p0, p3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;)V

    iput-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    .line 1021
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    .line 1022
    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 1023
    .local v0, "config":Landroid/content/res/Configuration;
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->orientation:I

    .line 1024
    if-eqz p4, :cond_0

    .line 1025
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v1, v2, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->activate(II)V

    .line 1026
    iget v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->touchCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->touchCount:I

    .line 1028
    :cond_0
    return-void
.end method


# virtual methods
.method protected cancel()V
    .locals 2

    .prologue
    .line 1033
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    const/4 v1, 0x4

    iput v1, v0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    .line 1034
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->deactivate()V

    .line 1035
    invoke-super {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->cancel()V

    .line 1036
    return-void
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1193
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1194
    invoke-super {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->draw(Landroid/graphics/Canvas;)V

    .line 1196
    :cond_0
    return-void
.end method

.method protected drawHandles(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1201
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1202
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->draw(Landroid/graphics/Canvas;)V

    .line 1206
    :goto_0
    return-void

    .line 1204
    :cond_0
    invoke-super {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->drawHandles(Landroid/graphics/Canvas;)V

    goto :goto_0
.end method

.method protected getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 1040
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1041
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-static {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->access$2(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;)I

    move-result v0

    .line 1042
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isEditing()Z
    .locals 1

    .prologue
    .line 1187
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v0

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    const/4 v2, -0x1

    .line 1047
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1048
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->hardKeyboardHidden:I

    iget v1, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-eq v0, v1, :cond_0

    .line 1049
    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 1050
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0, v2, v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->activate(II)V

    .line 1055
    :cond_0
    :goto_0
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->orientation:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_1

    .line 1057
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    new-instance v1, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$1;-><init>(Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;)V

    .line 1065
    const-wide/16 v2, 0x1f4

    .line 1057
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1068
    :cond_1
    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->hardKeyboardHidden:I

    .line 1069
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->orientation:I

    .line 1070
    return-void

    .line 1052
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->pause()V

    goto :goto_0
.end method

.method protected onPinchZoom()V
    .locals 1

    .prologue
    .line 1182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    .line 1183
    return-void
.end method

.method protected onTouchCancel()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 1171
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    if-nez v2, :cond_0

    const/4 v0, 0x1

    .line 1172
    .local v0, "handled":Z
    :goto_0
    iput-boolean v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    .line 1173
    iput-boolean v1, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    .line 1174
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorMoving(Z)V

    .line 1175
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 1176
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->startCursor(I)V

    .line 1177
    return v0

    .end local v0    # "handled":Z
    :cond_0
    move v0, v1

    .line 1171
    goto :goto_0
.end method

.method protected onTouchDown(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1074
    iget-boolean v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    if-eqz v2, :cond_1

    .line 1089
    :cond_0
    :goto_0
    return v0

    .line 1078
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iput v3, v2, Landroid/graphics/PointF;->x:F

    .line 1079
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iput v3, v2, Landroid/graphics/PointF;->y:F

    .line 1081
    iget v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->touchCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->touchCount:I

    .line 1083
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1084
    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-super {p0, v2, v3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->hitTest(II)Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 1085
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v2, :cond_2

    .line 1086
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorHandle(Z)V

    .line 1087
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 1089
    :cond_3
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchDown(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onTouchMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 9
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x1

    .line 1095
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v5, :cond_0

    iget-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    if-eqz v5, :cond_2

    .line 1096
    :cond_0
    const/4 v1, 0x0

    .line 1138
    :cond_1
    :goto_0
    return v1

    .line 1099
    :cond_2
    const/4 v1, 0x0

    .line 1100
    .local v1, "handled":Z
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    sub-float/2addr v5, v6

    float-to-int v3, v5

    .line 1101
    .local v3, "xDist":I
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    sub-float/2addr v5, v6

    float-to-int v4, v5

    .line 1104
    .local v4, "yDist":I
    iget-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isCursorMoving()Z

    move-result v5

    if-nez v5, :cond_3

    .line 1105
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    .line 1106
    .local v2, "maxTapMove":I
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v2, :cond_3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v2, :cond_3

    .line 1107
    const/4 v1, 0x1

    .line 1110
    .end local v2    # "maxTapMove":I
    :cond_3
    if-nez v1, :cond_4

    .line 1112
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isEditing()Z

    move-result v5

    if-nez v5, :cond_5

    .line 1114
    iput-boolean v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    .line 1115
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v1

    .line 1134
    :cond_4
    :goto_1
    if-eqz v1, :cond_1

    .line 1135
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v6, p1, Landroid/graphics/Point;->x:I

    iput v6, v5, Landroid/graphics/Point;->x:I

    .line 1136
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v6, p1, Landroid/graphics/Point;->y:I

    iput v6, v5, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 1119
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isCursorMoving()Z

    move-result v5

    if-nez v5, :cond_6

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    invoke-virtual {v5, v6, v7}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->inCursorHandle(FF)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1120
    :cond_6
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v5, v8}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorMoving(Z)V

    .line 1121
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->getCursorHandleRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1122
    .local v0, "cursorRect":Lcom/cerience/reader/render/XYRect;
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    iget v6, p1, Landroid/graphics/Point;->x:I

    iget v7, p1, Landroid/graphics/Point;->y:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v7, v8

    invoke-virtual {v5, v6, v7}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->activate(II)V

    .line 1127
    .end local v0    # "cursorRect":Lcom/cerience/reader/render/XYRect;
    :goto_2
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    iput v6, v5, Landroid/graphics/PointF;->x:F

    .line 1128
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    iput v6, v5, Landroid/graphics/PointF;->y:F

    .line 1129
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v6, p1, Landroid/graphics/Point;->x:I

    iput v6, v5, Landroid/graphics/Point;->x:I

    .line 1130
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v6, p1, Landroid/graphics/Point;->y:I

    iput v6, v5, Landroid/graphics/Point;->y:I

    .line 1131
    const/4 v1, 0x1

    goto :goto_1

    .line 1124
    :cond_7
    iput-boolean v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    .line 1125
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v6, 0x5

    invoke-virtual {v5, v3, v4, v6}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto :goto_2
.end method

.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 9
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1143
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v6, :cond_1

    iget-boolean v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    if-nez v6, :cond_1

    move v0, v4

    .line 1144
    .local v0, "handled":Z
    :goto_0
    iget-boolean v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    if-eqz v6, :cond_2

    .line 1146
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    .line 1147
    .local v2, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v6, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6, v8}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v1

    .line 1148
    .local v1, "mostVisisblePage":I
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6, v1, v4}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    move-result v3

    .line 1149
    .local v3, "scrolled":Z
    if-nez v3, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v4

    if-eq v4, v1, :cond_0

    .line 1150
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->deactivate()V

    .line 1151
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    .line 1161
    .end local v1    # "mostVisisblePage":I
    .end local v2    # "rs":Lcom/cerience/reader/app/RenderState;
    .end local v3    # "scrolled":Z
    :cond_0
    :goto_1
    iput-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->moved:Z

    .line 1162
    iput-boolean v5, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->zooming:Z

    .line 1163
    iput-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 1164
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->setCursorMoving(Z)V

    .line 1165
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->startCursor(I)V

    .line 1166
    return v0

    .end local v0    # "handled":Z
    :cond_1
    move v0, v5

    .line 1143
    goto :goto_0

    .line 1153
    .restart local v0    # "handled":Z
    :cond_2
    if-eqz v0, :cond_0

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    invoke-virtual {v6}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->isCursorMoving()Z

    move-result v6

    if-nez v6, :cond_0

    iget v6, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->touchCount:I

    if-le v6, v4, :cond_0

    .line 1158
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->editor:Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;

    iget v6, p1, Landroid/graphics/Point;->x:I

    iget v7, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v4, v6, v7}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator$InplaceTextEditor;->activate(II)V

    .line 1159
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_1
.end method
