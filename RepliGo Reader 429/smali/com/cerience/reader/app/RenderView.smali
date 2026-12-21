.class public Lcom/cerience/reader/app/RenderView;
.super Landroid/view/SurfaceView;
.source "RenderView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/RenderView$HistoryInfo;,
        Lcom/cerience/reader/app/RenderView$LinkRects;,
        Lcom/cerience/reader/app/RenderView$ScaleListener;,
        Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;
    }
.end annotation


# static fields
.field public static final CV_CENTER:I = 0x1

.field public static final CV_NONE:I = 0x0

.field public static final CV_OFFSET:I = 0x2

.field public static final CV_RELATIVE:I = 0x3

.field private static final DIR_DOWN:I = 0x4

.field private static final DIR_LEFT:I = 0x1

.field private static final DIR_RIGHT:I = 0x3

.field private static final DIR_UP:I = 0x2

.field public static final DM_ARROW:I = 0x6

.field public static final DM_CROSSOUT:I = 0xa

.field public static final DM_FREEHAND:I = 0x2

.field public static final DM_HIGHLIGHT:I = 0x8

.field public static final DM_LINE:I = 0x5

.field public static final DM_NONE:I = 0x0

.field public static final DM_OVAL:I = 0x4

.field public static final DM_RECTANGLE:I = 0x3

.field public static final DM_STICKY_NOTE:I = 0x1

.field public static final DM_TEXT_BOX:I = 0x7

.field public static final DM_UNDERLINE:I = 0x9

.field private static final KEYCODE_CTRL_RIGHT:I = 0x72

.field private static final KEYCODE_FORWARD_DEL:I = 0x70

.field private static final MIN_FLING_VELOCITY:I = 0x1f4

.field private static final MIN_LINK_VISIBLE_WH:I = 0x2

.field private static final MIN_REFRESH_TIME:J = 0x10L

.field private static final SCROLL_DIVISOR:I = 0xa

.field private static final SELECT_MIN_MOVE_AMOUNT:I = 0x3

.field public static final SH_FLING_FINAL:I = 0x3

.field public static final SH_FLING_INITIAL:I = 0x1

.field public static final SH_FLING_SUBSEQUENT:I = 0x2

.field public static final SH_KEYPAD:I = 0x4

.field public static final SH_NONE:I = 0x0

.field public static final SH_TOUCH:I = 0x5

.field public static final SH_TRACKBALL:I = 0x6

.field public static final SM_IMAGE_SELECTED:I = 0x1

.field public static final SM_NONE:I = 0x0

.field public static final SM_TEXT_SELECTED:I = 0x2

.field public static final SM_TOUCH_SELECTING_IMAGE:I = 0x3

.field public static final SM_TOUCH_SELECTING_TEXT:I = 0x4

.field public static final SM_TOUCH_SELECTING_WORD:I = 0x5

.field public static final SM_TRACKBALL_POSITIONING_CURSOR:I = 0x6

.field public static final SM_TRACKBALL_SELECTING_TEXT:I = 0x7

.field public static final ST_CROSSOUT:I = 0x3

.field public static final ST_HIGHLIGHT:I = 0x1

.field public static final ST_NONE:I = 0x0

.field public static final ST_UNDERLINE:I = 0x2

.field private static final TRACKBALL_IGNORE_TIME:I = 0x1f4

.field private static final TRACKBALL_SLOP:I = 0x3

.field private static UPDATES_FILE_EXT:Ljava/lang/String;


# instance fields
.field private actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

.field private activeLink:I

.field private activeLinkPressed:Z

.field private allowPageSync:Z

.field private animatePageSnapBack:Z

.field bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

.field private calcLinksThread:Ljava/lang/Thread;

.field commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

.field private ctx:Landroid/content/Context;

.field private doubleTapZooming:Z

.field private flingManager:Lcom/cerience/reader/app/FlingManager;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private history:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack",
            "<",
            "Lcom/cerience/reader/app/RenderView$HistoryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private historyEnabled:Z

.field private holder:Landroid/view/SurfaceHolder;

.field private ignoreTrackballUntilTime:J

.field private initialTouchDownScrollPos:Lcom/cerience/reader/render/XYPoint;

.field private invalidateHandler:Landroid/os/Handler;

.field private lastInvalidateTime:J

.field private linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

.field private loadDocThread:Ljava/lang/Thread;

.field private longPressActive:Z

.field private longPressHandler:Landroid/os/Handler;

.field private longPressIgnore:Z

.field private overlayBars:Lcom/cerience/reader/app/OverlayBars;

.field private pageTurnActive:Z

.field private pageTurnBackBitmap:Landroid/graphics/Bitmap;

.field private pageTurnCurPt:Landroid/graphics/Point;

.field private pageTurnEnabled:Z

.field private pageTurnForeBitmap:Landroid/graphics/Bitmap;

.field private pageTurnForeRect:Landroid/graphics/RectF;

.field private pageTurnStartPt:Landroid/graphics/Point;

.field private pageTurnTouch:Z

.field private passedReadOnlyCheck:Z

.field private res:Landroid/content/res/Resources;

.field private rs:Lcom/cerience/reader/app/RenderState;

.field private scaleDetector:Landroid/view/ScaleGestureDetector;

.field private scrollingToPage:Z

.field private searchColor:I

.field searchPopup:Lcom/cerience/reader/app/SearchPopup;

.field private searchRange:Lcom/cerience/reader/blocker/ObjRange;

.field private selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

.field private selectionMode:I

.field private selectionPt0:Landroid/graphics/Point;

.field private selectionPt1:Landroid/graphics/Point;

.field private selectionPtEvent:Landroid/graphics/Point;

.field private selectionPtOffset:Landroid/graphics/Point;

.field private selectionRange:Lcom/cerience/reader/blocker/ObjRange;

.field private selectionText:Ljava/lang/String;

.field private selectionTool:I

.field public selector:Lcom/cerience/reader/app/ObjectSelector;

.field private showedBars:Z

.field private surfaceValid:Z

.field private toolbar:Lcom/cerience/reader/app/Toolbar;

.field private trackBallDeltaX:I

.field private trackBallDeltaY:I

.field public ttsHelper:Lcom/cerience/reader/app/TTSHelper;

.field viewPopup:Lcom/cerience/reader/app/ViewPopup;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 170
    const-string v0, ".pdf.tmp"

    sput-object v0, Lcom/cerience/reader/app/RenderView;->UPDATES_FILE_EXT:Ljava/lang/String;

    .line 244
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 307
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 179
    new-instance v0, Lcom/cerience/reader/app/FlingManager;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/FlingManager;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    .line 180
    iput-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 181
    iput-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->animatePageSnapBack:Z

    .line 183
    const v0, 0xc000

    iput v0, p0, Lcom/cerience/reader/app/RenderView;->searchColor:I

    .line 185
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    .line 188
    new-instance v0, Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/RenderView$LinkRects;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    .line 189
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->history:Ljava/util/Stack;

    .line 193
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->initialTouchDownScrollPos:Lcom/cerience/reader/render/XYPoint;

    .line 203
    new-instance v0, Lcom/cerience/reader/app/RenderView$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/RenderView$1;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->invalidateHandler:Landroid/os/Handler;

    .line 212
    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->pageTurnEnabled:Z

    .line 213
    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->pageTurnTouch:Z

    .line 214
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    .line 215
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->pageTurnStartPt:Landroid/graphics/Point;

    .line 221
    iput v2, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 222
    iput v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 223
    iput-object v3, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    .line 224
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    .line 225
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    .line 226
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    .line 227
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    .line 232
    new-instance v0, Lcom/cerience/reader/app/TTSHelper;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/TTSHelper;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    .line 252
    new-instance v0, Lcom/cerience/reader/app/RenderView$2;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/RenderView$2;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->longPressHandler:Landroid/os/Handler;

    .line 313
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    .line 314
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    .line 317
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    .line 318
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 321
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->setScrollbarFadingEnabled(Z)V

    .line 324
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->setFocusableInTouchMode(Z)V

    .line 326
    new-instance v0, Lcom/cerience/reader/app/ObjectSelector;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 330
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->gestureDetector:Landroid/view/GestureDetector;

    .line 331
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->gestureDetector:Landroid/view/GestureDetector;

    # Enable GestureDetector long-press so TableReflowViewer can receive the event.
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    .line 333
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/cerience/reader/app/RenderView$ScaleListener;

    invoke-direct {v1, p0, v3}, Lcom/cerience/reader/app/RenderView$ScaleListener;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/RenderView$ScaleListener;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 335
    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->initMsgTextSize(Landroid/content/Context;)V

    .line 336
    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->performStartupChecks(Landroid/content/Context;)V

    .line 337
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;
    .locals 1

    .prologue
    .line 177
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 250
    iput-boolean p1, p0, Lcom/cerience/reader/app/RenderView;->longPressActive:Z

    return-void
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 3635
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v0

    return v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;
    .locals 1

    .prologue
    .line 179
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    return-object v0
.end method

.method static synthetic access$12(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 251
    iput-boolean p1, p0, Lcom/cerience/reader/app/RenderView;->longPressIgnore:Z

    return-void
.end method

.method static synthetic access$13(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 3639
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v0

    return v0
.end method

.method static synthetic access$14(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 194
    iput-boolean p1, p0, Lcom/cerience/reader/app/RenderView;->scrollingToPage:Z

    return-void
.end method

.method static synthetic access$15(Lcom/cerience/reader/app/RenderView;I)Z
    .locals 1

    .prologue
    .line 3690
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->isPageTurnAnimated(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$16(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 348
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->animatePageTurn(Z)V

    return-void
.end method

.method static synthetic access$17(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 3705
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v0

    return v0
.end method

.method static synthetic access$18(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 3667
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v0

    return v0
.end method

.method static synthetic access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;
    .locals 1

    .prologue
    .line 193
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->initialTouchDownScrollPos:Lcom/cerience/reader/render/XYPoint;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 1

    .prologue
    .line 3427
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getAnnotFromEvent(Landroid/view/MotionEvent;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$20(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 181
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->animatePageSnapBack:Z

    return v0
.end method

.method static synthetic access$21(Lcom/cerience/reader/app/RenderView;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 252
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->longPressHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$22(Lcom/cerience/reader/app/RenderView;)I
    .locals 1

    .prologue
    .line 185
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    return v0
.end method

.method static synthetic access$23(Lcom/cerience/reader/app/RenderView;I)V
    .locals 0

    .prologue
    .line 185
    iput p1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    return-void
.end method

.method static synthetic access$24(Lcom/cerience/reader/app/RenderView;Z)V
    .locals 0

    .prologue
    .line 186
    iput-boolean p1, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    return-void
.end method

.method static synthetic access$25(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)I
    .locals 1

    .prologue
    .line 3198
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getLinkFromEvent(Landroid/view/MotionEvent;)I

    move-result v0

    return v0
.end method

.method static synthetic access$26(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 251
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->longPressIgnore:Z

    return v0
.end method

.method static synthetic access$27(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 186
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    return v0
.end method

.method static synthetic access$28(Lcom/cerience/reader/app/RenderView;I)V
    .locals 0

    .prologue
    .line 3387
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->goToLink(I)V

    return-void
.end method

.method static synthetic access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/RenderView;)Z
    .locals 1

    .prologue
    .line 250
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->longPressActive:Z

    return v0
.end method

.method static synthetic access$30(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 190
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->loadDocThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$31(Lcom/cerience/reader/app/RenderView;Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 191
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$32(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderView$LinkRects;
    .locals 1

    .prologue
    .line 188
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    return-object v0
.end method

.method static synthetic access$33(Lcom/cerience/reader/app/RenderView;II)V
    .locals 0

    .prologue
    .line 4669
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/RenderView;->setToolColor(II)V

    return-void
.end method

.method static synthetic access$34(Lcom/cerience/reader/app/RenderView;)I
    .locals 1

    .prologue
    .line 222
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    return v0
.end method

.method static synthetic access$35(Lcom/cerience/reader/app/RenderView;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 223
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$36(Lcom/cerience/reader/app/RenderView;)Landroid/content/res/Resources;
    .locals 1

    .prologue
    .line 178
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    return-object v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/blocker/ObjRange;)V
    .locals 0

    .prologue
    .line 229
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    return-void
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/RenderView;)Landroid/graphics/Point;
    .locals 1

    .prologue
    .line 227
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/RenderView;I)V
    .locals 0

    .prologue
    .line 221
    iput p1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/ActionBarHelper;
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    return-object v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/RenderView;)I
    .locals 1

    .prologue
    .line 1341
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getZoomLevel()I

    move-result v0

    return v0
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/render/XYRect;)I
    .locals 1

    .prologue
    .line 1336
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getFitZoomLevel(Lcom/cerience/reader/render/XYRect;)I

    move-result v0

    return v0
.end method

.method private activateLinkOnNonTouchEvent(FF)Z
    .locals 7
    .param p1, "dx"    # F
    .param p2, "dy"    # F

    .prologue
    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 3108
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v4}, Lcom/cerience/reader/app/ObjectSelector;->isEditing()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3147
    :cond_0
    :goto_0
    return v3

    .line 3110
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 3111
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v4, :cond_2

    .line 3113
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v5, 0x5a

    if-ne v4, v5, :cond_3

    .line 3114
    move v2, p1

    .line 3115
    .local v2, "temp":F
    move p1, p2

    .line 3116
    neg-float p2, v2

    .line 3128
    .end local v2    # "temp":F
    :cond_2
    :goto_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    .line 3130
    cmpg-float v4, p1, v6

    if-gez v4, :cond_5

    .line 3131
    const/4 v0, 0x1

    .line 3139
    .local v0, "direction":I
    :goto_2
    iget v4, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    invoke-direct {p0, v4, v0}, Lcom/cerience/reader/app/RenderView;->getNextVisibleLink(II)I

    move-result v1

    .line 3140
    .local v1, "nextLink":I
    const/4 v4, -0x1

    if-eq v1, v4, :cond_0

    .line 3141
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    .line 3142
    iput-boolean v3, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    .line 3143
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 3144
    const/4 v3, 0x1

    goto :goto_0

    .line 3117
    .end local v0    # "direction":I
    .end local v1    # "nextLink":I
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v5, 0xb4

    if-ne v4, v5, :cond_4

    .line 3118
    neg-float p1, p1

    .line 3119
    neg-float p2, p2

    .line 3120
    goto :goto_1

    :cond_4
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v5, 0x10e

    if-ne v4, v5, :cond_2

    .line 3121
    move v2, p1

    .line 3122
    .restart local v2    # "temp":F
    neg-float p1, p2

    .line 3123
    move p2, v2

    goto :goto_1

    .line 3132
    .end local v2    # "temp":F
    :cond_5
    const/4 v0, 0x3

    .line 3133
    .restart local v0    # "direction":I
    goto :goto_2

    .line 3135
    .end local v0    # "direction":I
    :cond_6
    cmpg-float v4, p2, v6

    if-gez v4, :cond_7

    .line 3136
    const/4 v0, 0x2

    .restart local v0    # "direction":I
    goto :goto_2

    .line 3137
    .end local v0    # "direction":I
    :cond_7
    const/4 v0, 0x4

    .restart local v0    # "direction":I
    goto :goto_2
.end method

.method private allowNoBorderWidth()Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 4775
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v1, v1, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v1, :cond_1

    .line 4776
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v1, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4777
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/4 v3, 0x7

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    .line 4779
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_0
    return v1

    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_0
    move v1, v2

    .line 4777
    goto :goto_0

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_1
    move v1, v2

    .line 4779
    goto :goto_0
.end method

.method private animatePageTurn(Z)V
    .locals 25
    .param p1, "nextPage"    # Z

    .prologue
    .line 349
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v13, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 350
    .local v13, "newPageNum":I
    if-eqz p1, :cond_7

    .line 354
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v19, v0

    if-eqz v19, :cond_5

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v19

    if-eqz v19, :cond_5

    .line 356
    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 357
    new-instance v19, Landroid/graphics/RectF;

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    invoke-direct/range {v19 .. v23}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 358
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, v19

    iput-object v0, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 372
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    move/from16 v19, v0

    if-eqz v19, :cond_1

    .line 373
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnBackBitmap:Landroid/graphics/Bitmap;

    .line 374
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v20

    const/16 v21, 0x0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    .line 404
    :cond_1
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    move/from16 v19, v0

    if-eqz v19, :cond_4

    .line 405
    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 407
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnStartPt:Landroid/graphics/Point;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v20, v0

    move/from16 v0, v20

    float-to-int v0, v0

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v21, v0

    move/from16 v0, v21

    float-to-int v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/Point;->set(II)V

    .line 408
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v20, v0

    move/from16 v0, v20

    float-to-int v0, v0

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v21, v0

    move/from16 v0, v21

    float-to-int v0, v0

    move/from16 v21, v0

    add-int/lit8 v21, v21, -0x1

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/Point;->set(II)V

    .line 411
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Thread;->getPriority()I

    move-result v4

    .line 412
    .local v4, "curPriority":I
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v19

    const/16 v20, 0xa

    invoke-virtual/range {v19 .. v20}, Ljava/lang/Thread;->setPriority(I)V

    .line 413
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/pdf/CpdfRender;->setPriority(I)I

    move-result v14

    .line 415
    .local v14, "pdfPriority":I
    new-instance v10, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v10}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 416
    .local v10, "interpolator":Landroid/view/animation/DecelerateInterpolator;
    const/16 v8, 0x2ee

    .line 417
    .local v8, "duration":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/RectF;->height()F

    move-result v19

    const/high16 v20, 0x40400000    # 3.0f

    div-float v11, v19, v20

    .line 418
    .local v11, "maxDy":F
    float-to-double v0, v11

    move-wide/from16 v19, v0

    const-wide/high16 v21, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v23, 0x4000000000000000L    # 2.0

    invoke-static/range {v21 .. v24}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v21

    div-double v19, v19, v21

    move-wide/from16 v0, v19

    double-to-float v12, v0

    .line 419
    .local v12, "multDy":F
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 421
    .local v15, "startTime":J
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    if-eqz v19, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v19, v0

    if-nez v19, :cond_b

    .line 444
    :cond_2
    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 445
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    move/from16 v0, v19

    if-eq v13, v0, :cond_3

    .line 446
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move/from16 v2, v20

    move/from16 v3, v21

    invoke-virtual {v0, v13, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 448
    :cond_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v4}, Ljava/lang/Thread;->setPriority(I)V

    .line 449
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/CpdfRender;->setPriority(I)I

    .line 451
    .end local v4    # "curPriority":I
    .end local v8    # "duration":I
    .end local v10    # "interpolator":Landroid/view/animation/DecelerateInterpolator;
    .end local v11    # "maxDy":F
    .end local v12    # "multDy":F
    .end local v14    # "pdfPriority":I
    .end local v15    # "startTime":J
    :cond_4
    return-void

    .line 359
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v20

    move/from16 v0, v19

    move/from16 v1, v20

    if-ge v0, v1, :cond_0

    .line 361
    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 362
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v19, v0

    if-eqz v19, :cond_6

    .line 363
    new-instance v19, Landroid/graphics/RectF;

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    invoke-direct/range {v19 .. v23}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 368
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    add-int/lit8 v13, v19, 0x1

    .line 369
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v13}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 370
    .local v7, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v20, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v21

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    sub-int v21, v21, v22

    div-int/lit8 v21, v21, 0x2

    sub-int v20, v20, v21

    move/from16 v0, v20

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_0

    .line 365
    .end local v7    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 366
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v20, v0

    move/from16 v0, v20

    neg-int v0, v0

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v21, v0

    move/from16 v0, v21

    neg-int v0, v0

    move/from16 v21, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/RectF;->offset(FF)V

    goto/16 :goto_3

    .line 380
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v19, v0

    if-eqz v19, :cond_9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/render/RenderContext;->getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v19

    if-eqz v19, :cond_9

    .line 382
    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 383
    new-instance v19, Landroid/graphics/RectF;

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    invoke-direct/range {v19 .. v23}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 384
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Lcom/cerience/reader/render/RenderContext;->getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v20

    move-object/from16 v0, v20

    move-object/from16 v1, v19

    iput-object v0, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 398
    :cond_8
    :goto_4
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    move/from16 v19, v0

    if-eqz v19, :cond_1

    .line 399
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v20

    const/16 v21, 0x0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnBackBitmap:Landroid/graphics/Bitmap;

    .line 400
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    goto/16 :goto_1

    .line 385
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    const/16 v20, 0x1

    move/from16 v0, v19

    move/from16 v1, v20

    if-le v0, v1, :cond_8

    .line 387
    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 388
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v19, v0

    if-eqz v19, :cond_a

    .line 389
    new-instance v19, Landroid/graphics/RectF;

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    invoke-direct/range {v19 .. v23}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 394
    :goto_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    add-int/lit8 v13, v19, -0x1

    .line 395
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    invoke-virtual {v0, v13}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 396
    .restart local v7    # "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v20, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v21

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    sub-int v21, v21, v22

    div-int/lit8 v21, v21, 0x2

    sub-int v20, v20, v21

    move/from16 v0, v20

    move-object/from16 v1, v19

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_4

    .line 391
    .end local v7    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 392
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v20, v0

    move/from16 v0, v20

    neg-int v0, v0

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v21, v0

    move/from16 v0, v21

    neg-int v0, v0

    move/from16 v21, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/RectF;->offset(FF)V

    goto/16 :goto_5

    .line 422
    .restart local v4    # "curPriority":I
    .restart local v8    # "duration":I
    .restart local v10    # "interpolator":Landroid/view/animation/DecelerateInterpolator;
    .restart local v11    # "maxDy":F
    .restart local v12    # "multDy":F
    .restart local v14    # "pdfPriority":I
    .restart local v15    # "startTime":J
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 423
    .local v5, "curTime":J
    const/high16 v19, 0x3f800000    # 1.0f

    sub-long v20, v5, v15

    move-wide/from16 v0, v20

    long-to-float v0, v0

    move/from16 v20, v0

    int-to-float v0, v8

    move/from16 v21, v0

    div-float v20, v20, v21

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 424
    .local v9, "interpValue":F
    invoke-virtual {v10, v9}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v9

    .line 426
    const/high16 v19, 0x3f800000    # 1.0f

    cmpg-float v19, v9, v19

    if-gez v19, :cond_2

    .line 427
    if-nez p1, :cond_c

    .line 429
    const/high16 v19, 0x3f800000    # 1.0f

    sub-float v9, v19, v9

    .line 431
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/RectF;->width()F

    move-result v20

    const/high16 v21, 0x40000000    # 2.0f

    mul-float v20, v20, v21

    mul-float v20, v20, v9

    sub-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v17, v0

    .line 435
    .local v17, "x":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v19, v0

    sub-float v19, v19, v11

    const/high16 v20, 0x3f000000    # 0.5f

    sub-float v20, v9, v20

    move/from16 v0, v20

    float-to-double v0, v0

    move-wide/from16 v20, v0

    const-wide/high16 v22, 0x4000000000000000L    # 2.0

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v20

    float-to-double v0, v12

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    move-wide/from16 v0, v20

    double-to-int v0, v0

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    add-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v0, v0

    move/from16 v19, v0

    add-int/lit8 v18, v19, -0x1

    .line 436
    .local v18, "y":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Point;->set(II)V

    .line 437
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_2
.end method

.method private clickSelectionCursor()V
    .locals 3

    .prologue
    const/4 v2, 0x7

    .line 3868
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 3870
    iput v2, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 3871
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 3872
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/graphics/Point;->y:I

    .line 3873
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 3878
    :cond_0
    :goto_0
    return-void

    .line 3874
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v0, v2, :cond_0

    .line 3875
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->copySelection()V

    .line 3876
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    goto :goto_0
.end method

.method private closestPoint(FFFFFF)Landroid/graphics/PointF;
    .locals 8
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "x3"    # F
    .param p6, "y3"    # F

    .prologue
    .line 4341
    sub-float v0, p3, p1

    .line 4342
    .local v0, "dx":F
    sub-float v1, p4, p2

    .line 4343
    .local v1, "dy":F
    sub-float v5, p5, p1

    mul-float/2addr v5, v0

    sub-float v6, p6, p2

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    mul-float v6, v0, v0

    mul-float v7, v1, v1

    add-float/2addr v6, v7

    div-float v2, v5, v6

    .line 4344
    .local v2, "u":F
    mul-float v5, v2, v0

    add-float v3, p1, v5

    .line 4345
    .local v3, "x":F
    mul-float v5, v2, v1

    add-float v4, p2, v5

    .line 4346
    .local v4, "y":F
    new-instance v5, Landroid/graphics/PointF;

    invoke-direct {v5, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v5
.end method

.method private createAnnotation(ILjava/lang/String;Ljava/lang/String;Ljava/util/Vector;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 12
    .param p1, "type"    # I
    .param p2, "subject"    # Ljava/lang/String;
    .param p3, "content"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;)",
            "Lcom/cerience/reader/cpdf/PdfAnnot;"
        }
    .end annotation

    .prologue
    .line 3517
    .local p4, "coords":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getWModes()Ljava/util/Vector;

    move-result-object v4

    .line 3518
    .local v4, "wModes":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getAuthor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 3519
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getDefaultColor(I)I

    move-result v6

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getDefaultFillColor(I)I

    move-result v7

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getDefaultFontSize(I)F

    move-result v8

    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getDefaultWidth(I)F

    move-result v9

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v10

    move v0, p1

    move-object v1, p2

    move-object/from16 v3, p4

    .line 3518
    invoke-static/range {v0 .. v10}, Lcom/cerience/reader/cpdf/PdfAnnot;->createInstance(ILjava/lang/String;Ljava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IIIFFLcom/cerience/reader/cpdf/PdfAnnotList;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v11

    .line 3520
    .local v11, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/cpdf/PdfAnnotList;->addUserAnnotObj(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 3521
    invoke-virtual {v11, p3}, Lcom/cerience/reader/cpdf/PdfAnnot;->setContents(Ljava/lang/String;)V

    .line 3522
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v0, :cond_1

    .line 3523
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->makeReflowAnnotationBlocks(III)V

    .line 3531
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 3532
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 3533
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    .line 3534
    return-object v11

    .line 3524
    :cond_1
    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/16 v1, 0x12

    if-eq v0, v1, :cond_0

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfAnnot;->isTextMarkup()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3526
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 3527
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v11, v1}, Lcom/cerience/reader/app/AnnotSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 3528
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    goto :goto_0
.end method

.method private deleteAnnotRecoveryFile()V
    .locals 4

    .prologue
    .line 1000
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v2, :cond_0

    .line 1001
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Utils;->explodePathName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1002
    .local v1, "parts":[Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/cerience/reader/app/RenderView;->UPDATES_FILE_EXT:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1003
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1005
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1009
    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "parts":[Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 1006
    .restart local v0    # "file":Ljava/io/File;
    .restart local v1    # "parts":[Ljava/lang/String;
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private drawFormFieldHighlights(Landroid/graphics/Canvas;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 4350
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v12, v12, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v12, :cond_1

    .line 4351
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 4352
    .local v4, "p":Landroid/graphics/Paint;
    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4353
    const/4 v12, 0x1

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 4354
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v12}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v12

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v13, v13, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v12, v13}, Lcom/cerience/reader/cpdf/PdfAnnotList;->pageIter(I)Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v12

    invoke-virtual {v12}, Lcom/cerience/reader/cpdf/PdfAnnotList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_2

    .line 4396
    .end local v4    # "p":Landroid/graphics/Paint;
    :cond_1
    return-void

    .line 4354
    .restart local v4    # "p":Landroid/graphics/Paint;
    :cond_2
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 4355
    .local v8, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    .line 4356
    .local v3, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isSupported()Z

    move-result v13

    if-eqz v13, :cond_0

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->hasHighlight()Z

    move-result v13

    if-eqz v13, :cond_0

    .line 4359
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v13

    invoke-direct {v1, v13}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 4360
    .local v1, "devR":Lcom/cerience/reader/render/XYRect;
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v13, v13, -0x1

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 4361
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v13, v13, -0x1

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 4362
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v1}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v7

    .line 4364
    .local v7, "screenRect":Landroid/graphics/Rect;
    iget v13, v7, Landroid/graphics/Rect;->left:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v14

    if-lt v13, v14, :cond_3

    iget v13, v7, Landroid/graphics/Rect;->right:I

    if-lez v13, :cond_0

    :cond_3
    iget v13, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v14

    if-lt v13, v14, :cond_4

    iget v13, v7, Landroid/graphics/Rect;->bottom:I

    if-lez v13, :cond_0

    .line 4365
    :cond_4
    const v13, -0x221b01

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 4366
    new-instance v13, Landroid/graphics/PorterDuffXfermode;

    sget-object v14, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v13, v14}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4367
    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 4369
    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v13

    if-eqz v13, :cond_0

    .line 4371
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 4372
    .local v2, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v13, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v14, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v10, v13, v14

    .line 4373
    .local v10, "x2":I
    add-int/lit8 v9, v10, -0x28

    .line 4374
    .local v9, "x1":I
    new-instance v6, Lcom/cerience/reader/render/XYRect;

    iget v13, v2, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v14, v10, v9

    iget v15, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v15, v15, -0x1

    invoke-direct {v6, v9, v13, v14, v15}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 4375
    .local v6, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v6}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v7

    .line 4376
    const v13, -0x333334

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 4377
    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4378
    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 4381
    iget v13, v7, Landroid/graphics/Rect;->left:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v14

    div-int/lit8 v14, v14, 0x4

    add-int v9, v13, v14

    .line 4382
    iget v13, v7, Landroid/graphics/Rect;->right:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v14

    div-int/lit8 v14, v14, 0x4

    sub-int v10, v13, v14

    .line 4383
    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v13

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v14

    div-int/lit8 v14, v14, 0x3

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v15

    div-int/lit8 v15, v15, 0x3

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    add-int v11, v13, v14

    .line 4384
    .local v11, "y2":I
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 4385
    .local v5, "path":Landroid/graphics/Path;
    int-to-float v13, v9

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4386
    int-to-float v13, v10

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4387
    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v13

    int-to-float v13, v13

    int-to-float v14, v11

    invoke-virtual {v5, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4388
    int-to-float v13, v9

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4389
    const/high16 v13, -0x1000000

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 4390
    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0
.end method

.method private drawLink(Landroid/graphics/Canvas;IZ)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "curLink"    # I
    .param p3, "pressed"    # Z

    .prologue
    .line 3181
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    .line 3182
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v1, p2}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 3183
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v2, 0x7f060010

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {p0, p1, v0, v1, p3}, Lcom/cerience/reader/app/RenderView;->drawPageRect(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;IZ)V

    .line 3185
    .end local v0    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_0
    return-void
.end method

.method private drawMagnifier(Landroid/graphics/Canvas;)V
    .locals 28
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 3906
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    move/from16 v23, v0

    const/16 v24, 0x4

    move/from16 v0, v23

    move/from16 v1, v24

    if-eq v0, v1, :cond_0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    move/from16 v23, v0

    const/16 v24, 0x5

    move/from16 v0, v23

    move/from16 v1, v24

    if-ne v0, v1, :cond_1

    .line 3908
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v24, v0

    add-int v23, v23, v24

    if-nez v23, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v24, v0

    add-int v23, v23, v24

    if-nez v23, :cond_2

    .line 4009
    :cond_1
    :goto_0
    return-void

    .line 3911
    :cond_2
    const/16 v16, 0xbe

    .line 3912
    .local v16, "scaledBmpWidth":I
    const/16 v15, 0x5a

    .line 3913
    .local v15, "scaledBmpHeight":I
    const/16 v6, 0x1e

    .line 3914
    .local v6, "arrowWidth":I
    const/16 v5, 0x14

    .line 3915
    .local v5, "arrowHeight":I
    const/4 v7, 0x5

    .line 3917
    .local v7, "borderSize":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_5

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    move/from16 v23, v0

    :goto_1
    div-int/lit8 v22, v23, 0x64

    .line 3918
    .local v22, "zoomLevel":I
    const/16 v23, 0x64

    move/from16 v0, v22

    move/from16 v1, v23

    if-ge v0, v1, :cond_6

    .line 3919
    const/high16 v23, 0x42c80000    # 100.0f

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v24, v0

    div-float v14, v23, v24

    .line 3924
    .local v14, "scaleFactor":F
    :goto_2
    new-instance v9, Landroid/util/DisplayMetrics;

    invoke-direct {v9}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3925
    .local v9, "dm":Landroid/util/DisplayMetrics;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    move-object/from16 v23, v0

    check-cast v23, Landroid/app/Activity;

    invoke-virtual/range {v23 .. v23}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v23

    invoke-interface/range {v23 .. v23}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v23

    move-object/from16 v0, v23

    invoke-virtual {v0, v9}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 3926
    const/16 v23, 0xbe

    iget v0, v9, Landroid/util/DisplayMetrics;->xdpi:F

    move/from16 v24, v0

    move/from16 v0, v24

    float-to-int v0, v0

    move/from16 v24, v0

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 3927
    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v23, v0

    const/high16 v24, 0x3f000000    # 0.5f

    mul-float v23, v23, v24

    move/from16 v0, v23

    float-to-int v15, v0

    .line 3928
    add-int/lit8 v23, v15, 0xa

    div-int/lit8 v5, v23, 0x5

    .line 3929
    int-to-float v0, v5

    move/from16 v23, v0

    const/high16 v24, 0x3fc00000    # 1.5f

    mul-float v23, v23, v24

    move/from16 v0, v23

    float-to-int v6, v0

    .line 3931
    new-instance v8, Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v24, v0

    add-int v23, v23, v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v25, v0

    add-int v24, v24, v25

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-direct {v8, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    .line 3934
    .local v8, "centerPt":Landroid/graphics/Point;
    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v23, v0

    div-float v21, v23, v14

    .line 3935
    .local v21, "unscaledBmpWidth":F
    int-to-float v0, v15

    move/from16 v23, v0

    div-float v20, v23, v14

    .line 3936
    .local v20, "unscaledBmpHeight":F
    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v21, v23

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v19

    .line 3937
    .local v19, "unscaledBmpHalfWidth":I
    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v20, v23

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v18

    .line 3938
    .local v18, "unscaledBmpHalfHeight":I
    new-instance v17, Landroid/graphics/Rect;

    iget v0, v8, Landroid/graphics/Point;->x:I

    move/from16 v23, v0

    sub-int v23, v23, v19

    .line 3939
    iget v0, v8, Landroid/graphics/Point;->y:I

    move/from16 v24, v0

    sub-int v24, v24, v18

    .line 3940
    iget v0, v8, Landroid/graphics/Point;->x:I

    move/from16 v25, v0

    add-int v25, v25, v19

    .line 3941
    iget v0, v8, Landroid/graphics/Point;->y:I

    move/from16 v26, v0

    add-int v26, v26, v18

    .line 3938
    move-object/from16 v0, v17

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v25

    move/from16 v4, v26

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 3944
    .local v17, "srcRect":Landroid/graphics/Rect;
    new-instance v10, Landroid/graphics/RectF;

    move-object/from16 v0, v17

    invoke-direct {v10, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 3945
    .local v10, "dstRect":Landroid/graphics/RectF;
    const/16 v23, 0x0

    add-int v24, v15, v7

    add-int v24, v24, v5

    move/from16 v0, v24

    neg-int v0, v0

    move/from16 v24, v0

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 3946
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Rect;->width()I

    move-result v23

    sub-int v23, v16, v23

    move/from16 v0, v23

    neg-int v0, v0

    move/from16 v23, v0

    div-int/lit8 v23, v23, 0x2

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    .line 3947
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Rect;->height()I

    move-result v24

    sub-int v24, v15, v24

    move/from16 v0, v24

    neg-int v0, v0

    move/from16 v24, v0

    div-int/lit8 v24, v24, 0x2

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    .line 3946
    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 3948
    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v23, v0

    int-to-float v0, v7

    move/from16 v24, v0

    sub-float v23, v23, v24

    const/16 v24, 0x0

    cmpg-float v23, v23, v24

    if-gez v23, :cond_3

    .line 3949
    const/16 v23, 0x0

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v24, v0

    int-to-float v0, v7

    move/from16 v25, v0

    sub-float v24, v24, v25

    move/from16 v0, v24

    neg-float v0, v0

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 3953
    :cond_3
    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v23, v0

    if-gez v23, :cond_7

    .line 3954
    const/16 v23, 0x0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v24, v0

    move/from16 v0, v24

    neg-int v0, v0

    move/from16 v24, v0

    move-object/from16 v0, v17

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 3960
    :cond_4
    :goto_3
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    .line 3961
    .local v12, "paint":Landroid/graphics/Paint;
    const/16 v23, 0x1

    move/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 3962
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v23, v0

    move-object/from16 v0, p1

    move-object/from16 v1, v23

    move-object/from16 v2, v17

    invoke-virtual {v0, v1, v2, v10, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3965
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 3966
    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 3968
    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    .line 3969
    .local v11, "matrix":Landroid/graphics/Matrix;
    new-instance v23, Landroid/graphics/RectF;

    move-object/from16 v0, v23

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v24, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-virtual {v11, v0, v10, v1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 3970
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 3973
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->drawPageAnnotations(Landroid/graphics/Canvas;)V

    .line 3976
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawSelection(Landroid/graphics/Canvas;)V

    .line 3979
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 3982
    const/16 v23, 0x1

    move/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 3983
    new-instance v13, Landroid/graphics/Path;

    invoke-direct {v13}, Landroid/graphics/Path;-><init>()V

    .line 3984
    .local v13, "path":Landroid/graphics/Path;
    sget-object v23, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    move-object/from16 v0, v23

    invoke-virtual {v13, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 3985
    neg-int v0, v7

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    neg-int v0, v7

    move/from16 v24, v0

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 3986
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    int-to-float v0, v5

    move/from16 v25, v0

    add-float v24, v24, v25

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3987
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    div-int/lit8 v24, v6, 0x2

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    sub-float v23, v23, v24

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3988
    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v23, v0

    int-to-float v0, v7

    move/from16 v24, v0

    add-float v23, v23, v24

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3989
    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v25, v0

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v26, v0

    int-to-float v0, v7

    move/from16 v27, v0

    sub-float v26, v26, v27

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v26

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3990
    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v24, v0

    int-to-float v0, v7

    move/from16 v25, v0

    add-float v24, v24, v25

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3991
    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v24, v0

    iget v0, v10, Landroid/graphics/RectF;->left:F

    move/from16 v25, v0

    int-to-float v0, v7

    move/from16 v26, v0

    add-float v25, v25, v26

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v26, v0

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v26

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3992
    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v23, v0

    int-to-float v0, v7

    move/from16 v24, v0

    sub-float v23, v23, v24

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3993
    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v24, v0

    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v25, v0

    iget v0, v10, Landroid/graphics/RectF;->top:F

    move/from16 v26, v0

    int-to-float v0, v7

    move/from16 v27, v0

    add-float v26, v26, v27

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v26

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3994
    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    int-to-float v0, v7

    move/from16 v25, v0

    sub-float v24, v24, v25

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3995
    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v23, v0

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    iget v0, v10, Landroid/graphics/RectF;->right:F

    move/from16 v25, v0

    int-to-float v0, v7

    move/from16 v26, v0

    sub-float v25, v25, v26

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v26, v0

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v26

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3996
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v23

    div-int/lit8 v24, v6, 0x2

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    add-float v23, v23, v24

    iget v0, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3997
    invoke-virtual {v13}, Landroid/graphics/Path;->close()V

    .line 3998
    int-to-float v0, v7

    move/from16 v23, v0

    int-to-float v0, v7

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 3999
    int-to-float v0, v7

    move/from16 v23, v0

    int-to-float v0, v7

    move/from16 v24, v0

    sget-object v25, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v0, v23

    move/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v13, v10, v0, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 4000
    const/16 v23, -0x1

    move/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 4001
    int-to-float v0, v7

    move/from16 v23, v0

    const/16 v24, 0x0

    const/16 v25, 0x2

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    const v26, -0xbbbbbc

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v26

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 4002
    sget-object v23, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4003
    move-object/from16 v0, p1

    invoke-virtual {v0, v13, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4004
    invoke-virtual {v12}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 4005
    const/high16 v23, -0x1000000

    move/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 4006
    sget-object v23, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4007
    move-object/from16 v0, p1

    invoke-virtual {v0, v13, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 3917
    .end local v8    # "centerPt":Landroid/graphics/Point;
    .end local v9    # "dm":Landroid/util/DisplayMetrics;
    .end local v10    # "dstRect":Landroid/graphics/RectF;
    .end local v11    # "matrix":Landroid/graphics/Matrix;
    .end local v12    # "paint":Landroid/graphics/Paint;
    .end local v13    # "path":Landroid/graphics/Path;
    .end local v14    # "scaleFactor":F
    .end local v17    # "srcRect":Landroid/graphics/Rect;
    .end local v18    # "unscaledBmpHalfHeight":I
    .end local v19    # "unscaledBmpHalfWidth":I
    .end local v20    # "unscaledBmpHeight":F
    .end local v21    # "unscaledBmpWidth":F
    .end local v22    # "zoomLevel":I
    :cond_5
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getZoomLevel()I

    move-result v23

    goto/16 :goto_1

    .line 3921
    .restart local v22    # "zoomLevel":I
    :cond_6
    const/high16 v14, 0x3f800000    # 1.0f

    .restart local v14    # "scaleFactor":F
    goto/16 :goto_2

    .line 3955
    .restart local v8    # "centerPt":Landroid/graphics/Point;
    .restart local v9    # "dm":Landroid/util/DisplayMetrics;
    .restart local v10    # "dstRect":Landroid/graphics/RectF;
    .restart local v17    # "srcRect":Landroid/graphics/Rect;
    .restart local v18    # "unscaledBmpHalfHeight":I
    .restart local v19    # "unscaledBmpHalfWidth":I
    .restart local v20    # "unscaledBmpHeight":F
    .restart local v21    # "unscaledBmpWidth":F
    :cond_7
    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_4

    .line 3956
    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v25, v0

    sub-int v24, v24, v25

    move-object/from16 v0, v17

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    goto/16 :goto_3
.end method

.method private drawPageRect(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;IZ)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "pageRect"    # Lcom/cerience/reader/blocker/PageRect;
    .param p3, "color"    # I
    .param p4, "active"    # Z

    .prologue
    .line 1012
    const/4 v3, 0x0

    .line 1013
    .local v3, "lastRect":Landroid/graphics/Rect;
    new-instance v7, Landroid/graphics/Region;

    invoke-direct {v7}, Landroid/graphics/Region;-><init>()V

    .line 1014
    .local v7, "region":Landroid/graphics/Region;
    iget-object v10, p2, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-nez v10, :cond_0

    .line 1033
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 1034
    .local v5, "p":Landroid/graphics/Paint;
    new-instance v10, Landroid/graphics/PorterDuffXfermode;

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v10, v11}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1035
    invoke-virtual {v5, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1036
    const/16 v10, 0xff

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1037
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const/4 v11, 0x3

    invoke-static {v10, v11}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v9

    .line 1038
    .local v9, "width":I
    new-instance v10, Landroid/graphics/CornerPathEffect;

    int-to-float v11, v9

    invoke-direct {v10, v11}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 1039
    if-eqz p4, :cond_3

    sget-object v10, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    :goto_1
    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1040
    int-to-float v10, v9

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1041
    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1043
    invoke-virtual {v7}, Landroid/graphics/Region;->getBoundaryPath()Landroid/graphics/Path;

    move-result-object v6

    .line 1044
    .local v6, "path":Landroid/graphics/Path;
    invoke-virtual {p1, v6, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1045
    return-void

    .line 1015
    .end local v5    # "p":Landroid/graphics/Paint;
    .end local v6    # "path":Landroid/graphics/Path;
    .end local v9    # "width":I
    :cond_0
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v11, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v11, v10}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v1

    .line 1020
    .local v1, "curRect":Landroid/graphics/Rect;
    if-eqz v3, :cond_1

    iget v10, v1, Landroid/graphics/Rect;->right:I

    iget v11, v3, Landroid/graphics/Rect;->left:I

    if-lt v10, v11, :cond_1

    iget v10, v1, Landroid/graphics/Rect;->left:I

    iget v11, v3, Landroid/graphics/Rect;->right:I

    if-le v10, v11, :cond_2

    .line 1022
    :cond_1
    move-object v4, v1

    .line 1029
    .local v4, "newRect":Landroid/graphics/Rect;
    :goto_2
    invoke-virtual {v7, v4}, Landroid/graphics/Region;->union(Landroid/graphics/Rect;)Z

    .line 1030
    move-object v3, v1

    goto :goto_0

    .line 1025
    .end local v4    # "newRect":Landroid/graphics/Rect;
    :cond_2
    iget v10, v1, Landroid/graphics/Rect;->top:I

    iget v11, v3, Landroid/graphics/Rect;->bottom:I

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 1026
    .local v8, "top":I
    iget v10, v1, Landroid/graphics/Rect;->bottom:I

    iget v11, v3, Landroid/graphics/Rect;->top:I

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1027
    .local v0, "bottom":I
    new-instance v4, Landroid/graphics/Rect;

    iget v10, v1, Landroid/graphics/Rect;->left:I

    iget v11, v1, Landroid/graphics/Rect;->right:I

    invoke-direct {v4, v10, v8, v11, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .restart local v4    # "newRect":Landroid/graphics/Rect;
    goto :goto_2

    .line 1039
    .end local v0    # "bottom":I
    .end local v1    # "curRect":Landroid/graphics/Rect;
    .end local v4    # "newRect":Landroid/graphics/Rect;
    .end local v8    # "top":I
    .restart local v5    # "p":Landroid/graphics/Paint;
    .restart local v9    # "width":I
    :cond_3
    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    goto :goto_1
.end method

.method private drawPageTurn(Landroid/graphics/Canvas;)V
    .locals 54
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 4014
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_0

    .line 4015
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    float-to-int v4, v4

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Landroid/graphics/Point;->x:I

    .line 4019
    :cond_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_13

    .line 4020
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    float-to-int v4, v4

    iput v4, v3, Landroid/graphics/Point;->y:I

    .line 4026
    :cond_1
    :goto_0
    new-instance v36, Landroid/graphics/Paint;

    invoke-direct/range {v36 .. v36}, Landroid/graphics/Paint;-><init>()V

    .line 4027
    .local v36, "p":Landroid/graphics/Paint;
    const/4 v3, 0x1

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 4032
    new-instance v40, Landroid/graphics/PointF;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnStartPt:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    move-object/from16 v0, v40

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4039
    .local v40, "referPt":Landroid/graphics/PointF;
    new-instance v35, Landroid/graphics/PointF;

    move-object/from16 v0, v40

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    move-object/from16 v0, v40

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    move-object/from16 v0, v35

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4046
    .local v35, "originPt":Landroid/graphics/PointF;
    move-object/from16 v0, v40

    iget v3, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    sub-float v44, v3, v4

    .line 4047
    .local v44, "rise":F
    const/4 v3, 0x0

    cmpl-float v3, v44, v3

    if-nez v3, :cond_2

    .line 4048
    const v44, 0x3a83126f    # 0.001f

    .line 4050
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    move-object/from16 v0, v40

    iget v4, v0, Landroid/graphics/PointF;->x:F

    sub-float v45, v3, v4

    .line 4051
    .local v45, "run":F
    const/4 v3, 0x0

    cmpl-float v3, v45, v3

    if-nez v3, :cond_3

    .line 4052
    const v45, 0x3a83126f    # 0.001f

    .line 4054
    :cond_3
    div-float v41, v44, v45

    .line 4061
    .local v41, "referSlope":F
    const/high16 v3, -0x40800000    # -1.0f

    div-float v48, v3, v41

    .line 4066
    .local v48, "symmetrySlope":F
    const/16 v33, 0x0

    .line 4067
    .local v33, "leftIntersectPt":Landroid/graphics/PointF;
    const/16 v49, 0x0

    .line 4068
    .local v49, "topIntersectPt":Landroid/graphics/PointF;
    const/16 v42, 0x0

    .line 4069
    .local v42, "rightIntersectPt":Landroid/graphics/PointF;
    const/16 v24, 0x0

    .line 4072
    .local v24, "bottomIntersectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v35

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    div-float v4, v4, v48

    add-float v11, v3, v4

    .line 4073
    .local v11, "topX":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v11, v3

    if-ltz v3, :cond_4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v11, v3

    if-gtz v3, :cond_4

    .line 4074
    new-instance v49, Landroid/graphics/PointF;

    .end local v49    # "topIntersectPt":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v49

    invoke-direct {v0, v11, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4078
    .restart local v49    # "topIntersectPt":Landroid/graphics/PointF;
    :cond_4
    move-object/from16 v0, v35

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v5

    div-float v4, v4, v48

    add-float v15, v3, v4

    .line 4079
    .local v15, "bottomX":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v15, v3

    if-ltz v3, :cond_5

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v15, v3

    if-gtz v3, :cond_5

    .line 4080
    new-instance v24, Landroid/graphics/PointF;

    .end local v24    # "bottomIntersectPt":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v24

    invoke-direct {v0, v15, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4084
    .restart local v24    # "bottomIntersectPt":Landroid/graphics/PointF;
    :cond_5
    move-object/from16 v0, v35

    iget v3, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v35

    iget v4, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v5

    mul-float v4, v4, v48

    add-float v7, v3, v4

    .line 4085
    .local v7, "leftY":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    cmpl-float v3, v7, v3

    if-ltz v3, :cond_6

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    cmpg-float v3, v7, v3

    if-gtz v3, :cond_6

    .line 4086
    new-instance v33, Landroid/graphics/PointF;

    .end local v33    # "leftIntersectPt":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v33

    invoke-direct {v0, v3, v7}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4090
    .restart local v33    # "leftIntersectPt":Landroid/graphics/PointF;
    :cond_6
    move-object/from16 v0, v35

    iget v3, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v35

    iget v4, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v5

    mul-float v4, v4, v48

    add-float v43, v3, v4

    .line 4091
    .local v43, "rightY":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    cmpl-float v3, v43, v3

    if-ltz v3, :cond_7

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    cmpg-float v3, v43, v3

    if-gtz v3, :cond_7

    .line 4092
    new-instance v42, Landroid/graphics/PointF;

    .end local v42    # "rightIntersectPt":Landroid/graphics/PointF;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v42

    move/from16 v1, v43

    invoke-direct {v0, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4096
    .restart local v42    # "rightIntersectPt":Landroid/graphics/PointF;
    :cond_7
    const/16 v50, 0x0

    .line 4097
    .local v50, "topLeftIsReflected":Z
    const/16 v52, 0x0

    .line 4098
    .local v52, "topRightIsReflected":Z
    const/16 v27, 0x0

    .line 4099
    .local v27, "bottomRightIsReflected":Z
    const/16 v25, 0x0

    .line 4100
    .local v25, "bottomLeftIsReflected":Z
    const/16 v51, 0x0

    .line 4101
    .local v51, "topLeftReflectPt":Landroid/graphics/PointF;
    const/16 v53, 0x0

    .line 4102
    .local v53, "topRightReflectPt":Landroid/graphics/PointF;
    const/16 v26, 0x0

    .line 4103
    .local v26, "bottomLeftReflectPt":Landroid/graphics/PointF;
    const/16 v28, 0x0

    .line 4108
    .local v28, "bottomRightReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v35

    iget v4, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->left:F

    .line 4109
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v8, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v9, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v3, p0

    .line 4108
    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/app/RenderView;->closestPoint(FFFFFF)Landroid/graphics/PointF;

    move-result-object v29

    .line 4110
    .local v29, "closestPt":Landroid/graphics/PointF;
    new-instance v51, Landroid/graphics/PointF;

    .end local v51    # "topLeftReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v29

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 4111
    move-object/from16 v0, v29

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 4110
    move-object/from16 v0, v51

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4116
    .restart local v51    # "topLeftReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v35

    iget v9, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v10, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v12, v3, Landroid/graphics/RectF;->top:F

    .line 4117
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v13, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v14, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v8, p0

    .line 4116
    invoke-direct/range {v8 .. v14}, Lcom/cerience/reader/app/RenderView;->closestPoint(FFFFFF)Landroid/graphics/PointF;

    move-result-object v29

    .line 4118
    new-instance v53, Landroid/graphics/PointF;

    .end local v53    # "topRightReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v29

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 4119
    move-object/from16 v0, v29

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 4118
    move-object/from16 v0, v53

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4124
    .restart local v53    # "topRightReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v35

    iget v13, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v14, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    move/from16 v16, v0

    .line 4125
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->right:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    move/from16 v18, v0

    move-object/from16 v12, p0

    .line 4124
    invoke-direct/range {v12 .. v18}, Lcom/cerience/reader/app/RenderView;->closestPoint(FFFFFF)Landroid/graphics/PointF;

    move-result-object v29

    .line 4126
    new-instance v28, Landroid/graphics/PointF;

    .end local v28    # "bottomRightReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v29

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 4127
    move-object/from16 v0, v29

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 4126
    move-object/from16 v0, v28

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4132
    .restart local v28    # "bottomRightReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v35

    iget v13, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v35

    iget v14, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    move/from16 v16, v0

    .line 4133
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->left:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v0, v3, Landroid/graphics/RectF;->bottom:F

    move/from16 v18, v0

    move-object/from16 v12, p0

    .line 4132
    invoke-direct/range {v12 .. v18}, Lcom/cerience/reader/app/RenderView;->closestPoint(FFFFFF)Landroid/graphics/PointF;

    move-result-object v29

    .line 4134
    new-instance v26, Landroid/graphics/PointF;

    .end local v26    # "bottomLeftReflectPt":Landroid/graphics/PointF;
    move-object/from16 v0, v29

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    sub-float/2addr v3, v4

    .line 4135
    move-object/from16 v0, v29

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v29

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 4134
    move-object/from16 v0, v26

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4142
    .restart local v26    # "bottomLeftReflectPt":Landroid/graphics/PointF;
    if-nez v33, :cond_8

    if-eqz v49, :cond_9

    .line 4143
    :cond_8
    move-object/from16 v0, v53

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_9

    .line 4144
    const/16 v52, 0x1

    .line 4148
    :cond_9
    if-nez v33, :cond_a

    if-eqz v24, :cond_b

    .line 4149
    :cond_a
    move-object/from16 v0, v28

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_b

    .line 4150
    const/16 v27, 0x1

    .line 4154
    :cond_b
    if-eqz v33, :cond_c

    .line 4155
    const/4 v3, 0x0

    cmpg-float v3, v48, v3

    if-gtz v3, :cond_14

    .line 4156
    const/16 v50, 0x1

    .line 4164
    :cond_c
    :goto_1
    const/16 v38, 0x0

    .line 4165
    .local v38, "pathFront":Landroid/graphics/Path;
    const/16 v37, 0x0

    .line 4166
    .local v37, "pathBack":Landroid/graphics/Path;
    const/16 v46, 0x0

    .line 4167
    .local v46, "shadowPt1":Landroid/graphics/PointF;
    const/16 v47, 0x0

    .line 4168
    .local v47, "shadowPt2":Landroid/graphics/PointF;
    if-eqz v49, :cond_15

    if-eqz v24, :cond_15

    .line 4169
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4170
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4171
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4172
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4173
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4174
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4175
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v49

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4176
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v24

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4177
    move-object/from16 v46, v49

    .line 4178
    move-object/from16 v47, v24

    .line 4245
    :cond_d
    :goto_2
    if-eqz v38, :cond_12

    if-eqz v37, :cond_12

    .line 4246
    invoke-virtual/range {v38 .. v38}, Landroid/graphics/Path;->close()V

    .line 4248
    if-eqz v25, :cond_e

    .line 4249
    move-object/from16 v0, v26

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v26

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4251
    :cond_e
    if-eqz v27, :cond_f

    .line 4252
    move-object/from16 v0, v28

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v28

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4254
    :cond_f
    if-eqz v52, :cond_10

    .line 4255
    move-object/from16 v0, v53

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v53

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4257
    :cond_10
    if-eqz v50, :cond_11

    .line 4258
    move-object/from16 v0, v51

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v51

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4260
    :cond_11
    invoke-virtual/range {v37 .. v37}, Landroid/graphics/Path;->close()V

    .line 4263
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnBackBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v36

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4266
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 4267
    move-object/from16 v0, p1

    move-object/from16 v1, v38

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 4268
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v36

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4269
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 4273
    new-instance v16, Landroid/graphics/Matrix;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/Matrix;-><init>()V

    .line 4274
    .local v16, "matrix":Landroid/graphics/Matrix;
    const/16 v3, 0x8

    new-array v0, v3, [F

    move-object/from16 v17, v0

    .line 4275
    .local v17, "src":[F
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    aput v4, v17, v3

    const/4 v3, 0x1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    aput v4, v17, v3

    .line 4276
    const/4 v3, 0x2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    aput v4, v17, v3

    const/4 v3, 0x3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    aput v4, v17, v3

    .line 4277
    const/4 v3, 0x4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    aput v4, v17, v3

    const/4 v3, 0x5

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    aput v4, v17, v3

    .line 4278
    const/4 v3, 0x6

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    aput v4, v17, v3

    const/4 v3, 0x7

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    aput v4, v17, v3

    .line 4279
    const/16 v3, 0x8

    new-array v0, v3, [F

    move-object/from16 v19, v0

    .line 4280
    .local v19, "dst":[F
    const/4 v3, 0x0

    move-object/from16 v0, v53

    iget v4, v0, Landroid/graphics/PointF;->x:F

    aput v4, v19, v3

    const/4 v3, 0x1

    move-object/from16 v0, v53

    iget v4, v0, Landroid/graphics/PointF;->y:F

    aput v4, v19, v3

    .line 4281
    const/4 v3, 0x2

    move-object/from16 v0, v51

    iget v4, v0, Landroid/graphics/PointF;->x:F

    aput v4, v19, v3

    const/4 v3, 0x3

    move-object/from16 v0, v51

    iget v4, v0, Landroid/graphics/PointF;->y:F

    aput v4, v19, v3

    .line 4282
    const/4 v3, 0x4

    move-object/from16 v0, v26

    iget v4, v0, Landroid/graphics/PointF;->x:F

    aput v4, v19, v3

    const/4 v3, 0x5

    move-object/from16 v0, v26

    iget v4, v0, Landroid/graphics/PointF;->y:F

    aput v4, v19, v3

    .line 4283
    const/4 v3, 0x6

    move-object/from16 v0, v28

    iget v4, v0, Landroid/graphics/PointF;->x:F

    aput v4, v19, v3

    const/4 v3, 0x7

    move-object/from16 v0, v28

    iget v4, v0, Landroid/graphics/PointF;->y:F

    aput v4, v19, v3

    .line 4284
    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x4

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 4287
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4288
    const/4 v3, -0x1

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4289
    move-object/from16 v0, p1

    move-object/from16 v1, v37

    move-object/from16 v2, v36

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4290
    const/16 v3, 0x30

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4291
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 4292
    move-object/from16 v0, p1

    move-object/from16 v1, v37

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 4293
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    move-object/from16 v0, p1

    move-object/from16 v1, v16

    move-object/from16 v2, v36

    invoke-virtual {v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 4294
    const/16 v3, 0xff

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4295
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 4298
    const/high16 v3, -0x1000000

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4299
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4300
    move-object/from16 v0, p1

    move-object/from16 v1, v37

    move-object/from16 v2, v36

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4303
    new-instance v39, Landroid/graphics/Path;

    invoke-direct/range {v39 .. v39}, Landroid/graphics/Path;-><init>()V

    .line 4306
    .local v39, "pathShadow":Landroid/graphics/Path;
    const/high16 v34, 0x41800000    # 16.0f

    .line 4307
    .local v34, "lineWidth":F
    const/high16 v3, 0x40000000    # 2.0f

    div-float v32, v34, v3

    .line 4308
    .local v32, "halfWidth":F
    move-object/from16 v0, v46

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v47

    iget v4, v0, Landroid/graphics/PointF;->x:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1b

    .line 4309
    const-wide v22, 0x400921fb54442d18L    # Math.PI

    .line 4315
    .local v22, "angle":D
    :goto_3
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v30, v32, v3

    .line 4316
    .local v30, "dx":F
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v31, v32, v3

    .line 4317
    .local v31, "dy":F
    move-object/from16 v0, v46

    iget v3, v0, Landroid/graphics/PointF;->x:F

    sub-float v3, v3, v30

    move-object/from16 v0, v46

    iget v4, v0, Landroid/graphics/PointF;->y:F

    sub-float v4, v4, v31

    move-object/from16 v0, v39

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4318
    move-object/from16 v0, v47

    iget v3, v0, Landroid/graphics/PointF;->x:F

    sub-float v3, v3, v30

    move-object/from16 v0, v47

    iget v4, v0, Landroid/graphics/PointF;->y:F

    sub-float v4, v4, v31

    move-object/from16 v0, v39

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4319
    move-object/from16 v0, v47

    iget v3, v0, Landroid/graphics/PointF;->x:F

    add-float v3, v3, v30

    move-object/from16 v0, v47

    iget v4, v0, Landroid/graphics/PointF;->y:F

    add-float v4, v4, v31

    move-object/from16 v0, v39

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4320
    move-object/from16 v0, v46

    iget v3, v0, Landroid/graphics/PointF;->x:F

    add-float v3, v3, v30

    move-object/from16 v0, v46

    iget v4, v0, Landroid/graphics/PointF;->y:F

    add-float v4, v4, v31

    move-object/from16 v0, v39

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4321
    invoke-virtual/range {v39 .. v39}, Landroid/graphics/Path;->close()V

    .line 4322
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 4323
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 4324
    sget-object v3, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    move-object/from16 v0, p1

    move-object/from16 v1, v38

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    .line 4325
    sget-object v3, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    move-object/from16 v0, p1

    move-object/from16 v1, v37

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    .line 4326
    const v3, -0x777778

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4327
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    move/from16 v0, v32

    invoke-direct {v3, v0, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 4328
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4329
    move-object/from16 v0, p1

    move-object/from16 v1, v39

    move-object/from16 v2, v36

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4330
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 4332
    .end local v16    # "matrix":Landroid/graphics/Matrix;
    .end local v17    # "src":[F
    .end local v19    # "dst":[F
    .end local v22    # "angle":D
    .end local v30    # "dx":F
    .end local v31    # "dy":F
    .end local v32    # "halfWidth":F
    .end local v34    # "lineWidth":F
    .end local v39    # "pathShadow":Landroid/graphics/Path;
    :cond_12
    return-void

    .line 4021
    .end local v7    # "leftY":F
    .end local v11    # "topX":F
    .end local v15    # "bottomX":F
    .end local v24    # "bottomIntersectPt":Landroid/graphics/PointF;
    .end local v25    # "bottomLeftIsReflected":Z
    .end local v26    # "bottomLeftReflectPt":Landroid/graphics/PointF;
    .end local v27    # "bottomRightIsReflected":Z
    .end local v28    # "bottomRightReflectPt":Landroid/graphics/PointF;
    .end local v29    # "closestPt":Landroid/graphics/PointF;
    .end local v33    # "leftIntersectPt":Landroid/graphics/PointF;
    .end local v35    # "originPt":Landroid/graphics/PointF;
    .end local v36    # "p":Landroid/graphics/Paint;
    .end local v37    # "pathBack":Landroid/graphics/Path;
    .end local v38    # "pathFront":Landroid/graphics/Path;
    .end local v40    # "referPt":Landroid/graphics/PointF;
    .end local v41    # "referSlope":F
    .end local v42    # "rightIntersectPt":Landroid/graphics/PointF;
    .end local v43    # "rightY":F
    .end local v44    # "rise":F
    .end local v45    # "run":F
    .end local v46    # "shadowPt1":Landroid/graphics/PointF;
    .end local v47    # "shadowPt2":Landroid/graphics/PointF;
    .end local v48    # "symmetrySlope":F
    .end local v49    # "topIntersectPt":Landroid/graphics/PointF;
    .end local v50    # "topLeftIsReflected":Z
    .end local v51    # "topLeftReflectPt":Landroid/graphics/PointF;
    .end local v52    # "topRightIsReflected":Z
    .end local v53    # "topRightReflectPt":Landroid/graphics/PointF;
    :cond_13
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    .line 4022
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-int v4, v4

    iput v4, v3, Landroid/graphics/Point;->y:I

    goto/16 :goto_0

    .line 4158
    .restart local v7    # "leftY":F
    .restart local v11    # "topX":F
    .restart local v15    # "bottomX":F
    .restart local v24    # "bottomIntersectPt":Landroid/graphics/PointF;
    .restart local v25    # "bottomLeftIsReflected":Z
    .restart local v26    # "bottomLeftReflectPt":Landroid/graphics/PointF;
    .restart local v27    # "bottomRightIsReflected":Z
    .restart local v28    # "bottomRightReflectPt":Landroid/graphics/PointF;
    .restart local v29    # "closestPt":Landroid/graphics/PointF;
    .restart local v33    # "leftIntersectPt":Landroid/graphics/PointF;
    .restart local v35    # "originPt":Landroid/graphics/PointF;
    .restart local v36    # "p":Landroid/graphics/Paint;
    .restart local v40    # "referPt":Landroid/graphics/PointF;
    .restart local v41    # "referSlope":F
    .restart local v42    # "rightIntersectPt":Landroid/graphics/PointF;
    .restart local v43    # "rightY":F
    .restart local v44    # "rise":F
    .restart local v45    # "run":F
    .restart local v48    # "symmetrySlope":F
    .restart local v49    # "topIntersectPt":Landroid/graphics/PointF;
    .restart local v50    # "topLeftIsReflected":Z
    .restart local v51    # "topLeftReflectPt":Landroid/graphics/PointF;
    .restart local v52    # "topRightIsReflected":Z
    .restart local v53    # "topRightReflectPt":Landroid/graphics/PointF;
    :cond_14
    const/16 v25, 0x1

    goto/16 :goto_1

    .line 4179
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    .restart local v46    # "shadowPt1":Landroid/graphics/PointF;
    .restart local v47    # "shadowPt2":Landroid/graphics/PointF;
    :cond_15
    if-eqz v49, :cond_16

    if-eqz v42, :cond_16

    .line 4180
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4181
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4182
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4183
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4184
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4185
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4186
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4187
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v49

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4188
    move-object/from16 v0, v42

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4189
    move-object/from16 v46, v49

    .line 4190
    move-object/from16 v47, v42

    .line 4191
    goto/16 :goto_2

    :cond_16
    if-eqz v49, :cond_17

    if-eqz v33, :cond_17

    .line 4192
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4193
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4194
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4195
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4196
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4197
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    move-object/from16 v0, v49

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v49

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4198
    move-object/from16 v0, v33

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4199
    move-object/from16 v46, v49

    .line 4200
    move-object/from16 v47, v33

    .line 4201
    goto/16 :goto_2

    :cond_17
    if-eqz v42, :cond_18

    if-eqz v24, :cond_18

    .line 4202
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4203
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4204
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4205
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4206
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4207
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4208
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4209
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    move-object/from16 v0, v42

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4210
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v24

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4211
    move-object/from16 v46, v42

    .line 4212
    move-object/from16 v47, v24

    .line 4213
    goto/16 :goto_2

    :cond_18
    if-eqz v33, :cond_1a

    if-eqz v42, :cond_1a

    .line 4214
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4215
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4216
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    if-eqz v25, :cond_19

    .line 4217
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4218
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4219
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4220
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4221
    move-object/from16 v0, v42

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4222
    move-object/from16 v0, v33

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4231
    :goto_4
    move-object/from16 v46, v33

    .line 4232
    move-object/from16 v47, v42

    .line 4233
    goto/16 :goto_2

    .line 4224
    :cond_19
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4225
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4226
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4227
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4228
    move-object/from16 v0, v33

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4229
    move-object/from16 v0, v42

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v42

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    .line 4233
    :cond_1a
    if-eqz v33, :cond_d

    if-eqz v24, :cond_d

    .line 4234
    new-instance v38, Landroid/graphics/Path;

    .end local v38    # "pathFront":Landroid/graphics/Path;
    invoke-direct/range {v38 .. v38}, Landroid/graphics/Path;-><init>()V

    .line 4235
    .restart local v38    # "pathFront":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4236
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4237
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, v38

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4238
    new-instance v37, Landroid/graphics/Path;

    .end local v37    # "pathBack":Landroid/graphics/Path;
    invoke-direct/range {v37 .. v37}, Landroid/graphics/Path;-><init>()V

    .line 4239
    .restart local v37    # "pathBack":Landroid/graphics/Path;
    move-object/from16 v0, v33

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v33

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4240
    move-object/from16 v0, v24

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v24

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v37

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4241
    move-object/from16 v46, v33

    .line 4242
    move-object/from16 v47, v24

    goto/16 :goto_2

    .line 4311
    .restart local v16    # "matrix":Landroid/graphics/Matrix;
    .restart local v17    # "src":[F
    .restart local v19    # "dst":[F
    .restart local v32    # "halfWidth":F
    .restart local v34    # "lineWidth":F
    .restart local v39    # "pathShadow":Landroid/graphics/Path;
    :cond_1b
    move-object/from16 v0, v47

    iget v3, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v46

    iget v4, v0, Landroid/graphics/PointF;->x:F

    sub-float v30, v3, v4

    .line 4312
    .restart local v30    # "dx":F
    move-object/from16 v0, v47

    iget v3, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v46

    iget v4, v0, Landroid/graphics/PointF;->y:F

    sub-float v31, v3, v4

    .line 4313
    .restart local v31    # "dy":F
    div-float v3, v31, v30

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    const-wide v5, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v22, v3, v5

    .restart local v22    # "angle":D
    goto/16 :goto_3
.end method

.method private drawSearchResults(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1048
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v1, :cond_0

    .line 1049
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 1050
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    if-eqz v0, :cond_0

    .line 1051
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->searchColor:I

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->drawPageRect(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;IZ)V

    .line 1054
    .end local v0    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_0
    return-void
.end method

.method private drawSelection(Landroid/graphics/Canvas;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 4399
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    if-eqz v3, :cond_2

    .line 4400
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 4401
    .local v11, "p":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v4, 0x7f060012

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4402
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4403
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4405
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_1

    .line 4406
    new-instance v18, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v3, v3, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    .line 4407
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v5, v5, Lcom/cerience/reader/blocker/BlockObj;->reflowXEnd:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v6, v6, Lcom/cerience/reader/blocker/BlockObj;->reflowXBegin:I

    sub-int/2addr v5, v6

    .line 4408
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v6, v6, Lcom/cerience/reader/blocker/BlockObj;->reflowYEnd:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v7, v7, Lcom/cerience/reader/blocker/BlockObj;->reflowYBegin:I

    sub-int/2addr v6, v7

    .line 4406
    move-object/from16 v0, v18

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 4414
    .local v18, "xyRect":Lcom/cerience/reader/render/XYRect;
    :goto_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v15

    .line 4415
    .local v15, "rect":Landroid/graphics/Rect;
    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v11}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 4506
    .end local v11    # "p":Landroid/graphics/Paint;
    .end local v15    # "rect":Landroid/graphics/Rect;
    .end local v18    # "xyRect":Lcom/cerience/reader/render/XYRect;
    :cond_0
    :goto_1
    return-void

    .line 4410
    .restart local v11    # "p":Landroid/graphics/Paint;
    :cond_1
    new-instance v18, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v3, v3, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v4, v4, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    .line 4411
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v5, v5, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v6, v6, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v5, v6

    .line 4412
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v6, v6, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    iget v7, v7, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int/2addr v6, v7

    .line 4410
    move-object/from16 v0, v18

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .restart local v18    # "xyRect":Lcom/cerience/reader/render/XYRect;
    goto :goto_0

    .line 4416
    .end local v11    # "p":Landroid/graphics/Paint;
    .end local v18    # "xyRect":Lcom/cerience/reader/render/XYRect;
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v3, :cond_0

    .line 4417
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v6, v6, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v12

    .line 4418
    .local v12, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    if-eqz v12, :cond_0

    iget v3, v12, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 4419
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 4420
    .restart local v11    # "p":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-nez v3, :cond_4

    .line 4421
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4423
    new-instance v16, Landroid/graphics/Region;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/Region;-><init>()V

    .line 4424
    .local v16, "region":Landroid/graphics/Region;
    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v9

    .local v9, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_2
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_3

    .line 4430
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v4, 0x7f060012

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4431
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4432
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Region;->getBoundaryPath()Landroid/graphics/Path;

    move-result-object v2

    .line 4433
    .local v2, "path":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 4434
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4437
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4438
    const/4 v3, 0x0

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4439
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4498
    .end local v9    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .end local v16    # "region":Landroid/graphics/Region;
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->supportsResizableSelections:Z

    if-eqz v3, :cond_0

    .line 4499
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    .line 4500
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v4, 0x7

    if-eq v3, v4, :cond_0

    .line 4502
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v12}, Lcom/cerience/reader/app/RenderView;->drawSelectionHandles(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;)V

    goto/16 :goto_1

    .line 4425
    .end local v2    # "path":Landroid/graphics/Path;
    .restart local v9    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v16    # "region":Landroid/graphics/Region;
    :cond_3
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/XYRect;

    .line 4426
    .local v15, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v15, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v15, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v15, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v7

    iget v7, v15, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v15, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Landroid/graphics/Region;->union(Landroid/graphics/Rect;)Z

    goto :goto_2

    .line 4440
    .end local v9    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .end local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v16    # "region":Landroid/graphics/Region;
    :cond_4
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_9

    .line 4441
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 4442
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getHighlightColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4443
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4444
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 4445
    .restart local v2    # "path":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_5

    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_8

    .line 4447
    :cond_5
    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_4
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_7

    .line 4470
    :cond_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 4471
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 4447
    :cond_7
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/XYRect;

    .line 4448
    .restart local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    iget v3, v15, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v10, v3, 0x4

    .line 4449
    .local v10, "offset":I
    invoke-virtual {v15}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v14

    .line 4450
    .local v14, "r":Landroid/graphics/Rect;
    iget v3, v14, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4451
    iget v3, v14, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4452
    iget v3, v14, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v10

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v10

    int-to-float v4, v4

    iget v5, v14, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v10

    int-to-float v5, v5

    iget v6, v14, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v10

    int-to-float v6, v6

    iget v7, v14, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    iget v8, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4453
    iget v3, v14, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4454
    iget v3, v14, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v10

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v10

    int-to-float v4, v4

    iget v5, v14, Landroid/graphics/Rect;->left:I

    sub-int/2addr v5, v10

    int-to-float v5, v5

    iget v6, v14, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, v10

    int-to-float v6, v6

    iget v7, v14, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    iget v8, v14, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4455
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    goto :goto_4

    .line 4459
    .end local v10    # "offset":I
    .end local v14    # "r":Landroid/graphics/Rect;
    .end local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    :cond_8
    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_5
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/XYRect;

    .line 4460
    .restart local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    iget v3, v15, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v10, v3, 0x4

    .line 4461
    .restart local v10    # "offset":I
    invoke-virtual {v15}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v14

    .line 4462
    .restart local v14    # "r":Landroid/graphics/Rect;
    iget v3, v14, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4463
    iget v3, v14, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4464
    iget v3, v14, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, v10

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v10

    int-to-float v4, v4

    iget v5, v14, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, v10

    int-to-float v5, v5

    iget v6, v14, Landroid/graphics/Rect;->top:I

    sub-int/2addr v6, v10

    int-to-float v6, v6

    iget v7, v14, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    iget v8, v14, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4465
    iget v3, v14, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4466
    iget v3, v14, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v10

    int-to-float v3, v3

    iget v4, v14, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v4, v10

    int-to-float v4, v4

    iget v5, v14, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v10

    int-to-float v5, v5

    iget v6, v14, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v10

    int-to-float v6, v6

    iget v7, v14, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    iget v8, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4467
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    goto :goto_5

    .line 4473
    .end local v2    # "path":Landroid/graphics/Path;
    .end local v10    # "offset":I
    .end local v14    # "r":Landroid/graphics/Rect;
    .end local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    :cond_9
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getUnderlineColor(Landroid/content/Context;)I

    move-result v3

    :goto_6
    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4474
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4475
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const/4 v4, 0x5

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v4, v4, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    mul-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v4, v4, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    div-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4476
    const/4 v3, 0x1

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 4477
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 4478
    .restart local v2    # "path":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_d

    const/16 v13, 0xd

    .line 4479
    .local v13, "percent":I
    :goto_7
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_a

    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_f

    .line 4481
    :cond_a
    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_e

    .line 4494
    :cond_b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 4495
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 4473
    .end local v2    # "path":Landroid/graphics/Path;
    .end local v13    # "percent":I
    :cond_c
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getCrossOutColor(Landroid/content/Context;)I

    move-result v3

    goto :goto_6

    .line 4478
    .restart local v2    # "path":Landroid/graphics/Path;
    :cond_d
    const/16 v13, 0x2b

    goto :goto_7

    .line 4481
    .restart local v13    # "percent":I
    :cond_e
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/XYRect;

    .line 4482
    .restart local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    iget v4, v15, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/2addr v5, v13

    div-int/lit8 v5, v5, 0x64

    sub-int v19, v4, v5

    .line 4483
    .local v19, "y":I
    iget v4, v15, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v4, v4

    move/from16 v0, v19

    int-to-float v5, v0

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4484
    iget v4, v15, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    move/from16 v0, v19

    int-to-float v5, v0

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_8

    .line 4488
    .end local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v19    # "y":I
    :cond_f
    iget-object v3, v12, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/XYRect;

    .line 4489
    .restart local v15    # "rect":Lcom/cerience/reader/render/XYRect;
    iget v4, v15, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/2addr v5, v13

    div-int/lit8 v5, v5, 0x64

    sub-int v17, v4, v5

    .line 4490
    .local v17, "x":I
    move/from16 v0, v17

    int-to-float v4, v0

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v5, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4491
    move/from16 v0, v17

    int-to-float v4, v0

    iget v5, v15, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v15, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_9
.end method

.method private drawSelectionCursor(Landroid/graphics/Canvas;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v10, 0x0

    .line 4509
    iget v7, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v8, 0x6

    if-eq v7, v8, :cond_0

    .line 4510
    iget v7, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v8, 0x7

    if-ne v7, v8, :cond_2

    .line 4511
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f020019

    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4512
    .local v0, "bm":Landroid/graphics/Bitmap;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->y:I

    int-to-float v9, v9

    invoke-virtual {p0, v7, v8, v9}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v3

    .line 4513
    .local v3, "pt":Landroid/graphics/Point;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 4514
    .local v4, "width":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 4515
    .local v1, "height":I
    iget v7, v3, Landroid/graphics/Point;->x:I

    div-int/lit8 v8, v4, 0x2

    sub-int v5, v7, v8

    .line 4516
    .local v5, "x":I
    iget v7, v3, Landroid/graphics/Point;->y:I

    div-int/lit8 v8, v1, 0x2

    sub-int v6, v7, v8

    .line 4517
    .local v6, "y":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    if-eqz v7, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v8, 0xb4

    if-ne v7, v8, :cond_3

    .line 4518
    :cond_1
    int-to-float v7, v5

    int-to-float v8, v6

    invoke-virtual {p1, v0, v7, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4526
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    .end local v1    # "height":I
    .end local v3    # "pt":Landroid/graphics/Point;
    .end local v4    # "width":I
    .end local v5    # "x":I
    .end local v6    # "y":I
    :cond_2
    :goto_0
    return-void

    .line 4520
    .restart local v0    # "bm":Landroid/graphics/Bitmap;
    .restart local v1    # "height":I
    .restart local v3    # "pt":Landroid/graphics/Point;
    .restart local v4    # "width":I
    .restart local v5    # "x":I
    .restart local v6    # "y":I
    :cond_3
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 4521
    .local v2, "matrix":Landroid/graphics/Matrix;
    const/high16 v7, 0x42b40000    # 90.0f

    div-int/lit8 v8, v4, 0x2

    int-to-float v8, v8

    div-int/lit8 v9, v1, 0x2

    int-to-float v9, v9

    invoke-virtual {v2, v7, v8, v9}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 4522
    int-to-float v7, v5

    int-to-float v8, v6

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 4523
    invoke-virtual {p1, v0, v2, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_0
.end method

.method private drawSelectionHandles(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "pageRect"    # Lcom/cerience/reader/blocker/PageRect;

    .prologue
    .line 4529
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 4530
    .local v3, "paint":Landroid/graphics/Paint;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const/16 v8, 0xc

    invoke-static {v7, v8}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v1

    .line 4531
    .local v1, "horzOffset":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const/4 v8, 0x2

    invoke-static {v7, v8}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v6

    .line 4535
    .local v6, "vertOffset":I
    iget-object v7, p2, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 4536
    .local v4, "rect":Lcom/cerience/reader/render/XYRect;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v7, :cond_0

    iget-object v7, p2, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v7, :cond_2

    .line 4538
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f02007c

    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4539
    .local v0, "handle":Landroid/graphics/Bitmap;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v8, v4, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v8, v8

    iget v9, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v10, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    invoke-virtual {p0, v7, v8, v9}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v5

    .line 4541
    .local v5, "screenPt":Landroid/graphics/Point;
    iget v7, v5, Landroid/graphics/Point;->x:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    sub-int/2addr v8, v1

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    int-to-float v7, v7

    iget v8, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v6

    add-int/lit8 v8, v8, 0x1

    int-to-float v8, v8

    invoke-virtual {p1, v0, v7, v8, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4553
    :goto_0
    iget-object v7, p2, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v4

    .end local v4    # "rect":Lcom/cerience/reader/render/XYRect;
    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 4554
    .restart local v4    # "rect":Lcom/cerience/reader/render/XYRect;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v8, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    int-to-float v8, v8

    iget v9, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v10, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    invoke-virtual {p0, v7, v8, v9}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v5

    .line 4555
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v7, :cond_1

    iget-object v7, p2, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v7, :cond_3

    .line 4557
    :cond_1
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f02007e

    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4558
    iget v7, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v7, v1

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    iget v8, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr v8, v6

    add-int/lit8 v8, v8, 0x1

    int-to-float v8, v8

    invoke-virtual {p1, v0, v7, v8, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4567
    :goto_1
    return-void

    .line 4544
    .end local v0    # "handle":Landroid/graphics/Bitmap;
    .end local v5    # "screenPt":Landroid/graphics/Point;
    :cond_2
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f02007e

    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4545
    .restart local v0    # "handle":Landroid/graphics/Bitmap;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v8, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    int-to-float v8, v8

    iget v9, v4, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v9, v9

    invoke-virtual {p0, v7, v8, v9}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v5

    .line 4546
    .restart local v5    # "screenPt":Landroid/graphics/Point;
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 4547
    .local v2, "matrix":Landroid/graphics/Matrix;
    const/high16 v7, -0x3d4c0000    # -90.0f

    invoke-virtual {v2, v7}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 4548
    iget v7, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v7, v6

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    iget v8, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v8, v1

    add-int/lit8 v8, v8, -0x1

    int-to-float v8, v8

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 4549
    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 4561
    .end local v2    # "matrix":Landroid/graphics/Matrix;
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f02007c

    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4562
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 4563
    .restart local v2    # "matrix":Landroid/graphics/Matrix;
    const/high16 v7, -0x3d4c0000    # -90.0f

    invoke-virtual {v2, v7}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 4564
    iget v7, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v7, v6

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    iget v8, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    sub-int/2addr v9, v1

    add-int/2addr v8, v9

    add-int/lit8 v8, v8, 0x1

    int-to-float v8, v8

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 4565
    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_1
.end method

.method private drawTTSHighlight(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 1057
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v2}, Lcom/cerience/reader/app/TTSHelper;->getObjRange()Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v1

    .line 1058
    .local v1, "ttsRange":Lcom/cerience/reader/blocker/ObjRange;
    if-eqz v1, :cond_0

    .line 1059
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v1, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 1060
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    if-eqz v0, :cond_0

    .line 1061
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v2}, Lcom/cerience/reader/app/TTSHelper;->getHightlightColor()I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {p0, p1, v0, v2, v3}, Lcom/cerience/reader/app/RenderView;->drawPageRect(Landroid/graphics/Canvas;Lcom/cerience/reader/blocker/PageRect;IZ)V

    .line 1064
    .end local v0    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_0
    return-void
.end method

.method private getActionBarPopupWidth()I
    .locals 1

    .prologue
    .line 3057
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3058
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup;->getWidth()I

    move-result v0

    .line 3066
    :goto_0
    return v0

    .line 3060
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/CommentsPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3061
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/CommentsPopup;->getWidth()I

    move-result v0

    goto :goto_0

    .line 3063
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3064
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup;->getWidth()I

    move-result v0

    goto :goto_0

    .line 3066
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getAnnotFromEvent(Landroid/view/MotionEvent;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 11
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v10, 0x0

    .line 3428
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v7, :cond_0

    .line 3429
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    .line 3430
    .local v1, "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v7, :cond_0

    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v7

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v7}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasAnnotObjs(I)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 3431
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {p0, v7, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v4

    .line 3432
    .local v4, "pagePt":Landroid/graphics/Point;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v8, 0x1

    invoke-virtual {v1, v7, v8}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v2

    .line 3433
    .local v2, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v6

    .line 3435
    .local v6, "size":I
    add-int/lit8 v3, v6, -0x1

    .local v3, "i":I
    :goto_0
    if-gez v3, :cond_2

    .line 3455
    .end local v1    # "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    .end local v2    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v3    # "i":I
    .end local v4    # "pagePt":Landroid/graphics/Point;
    .end local v6    # "size":I
    :cond_0
    :goto_1
    const/4 v0, 0x0

    :cond_1
    return-object v0

    .line 3436
    .restart local v1    # "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    .restart local v2    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v3    # "i":I
    .restart local v4    # "pagePt":Landroid/graphics/Point;
    .restart local v6    # "size":I
    :cond_2
    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 3437
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isSupported()Z

    move-result v7

    if-eqz v7, :cond_6

    iget v7, v4, Landroid/graphics/Point;->x:I

    iget v8, v4, Landroid/graphics/Point;->y:I

    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v9, v9, Lcom/cerience/reader/app/RenderState;->readMode:Z

    invoke-virtual {v0, v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfAnnot;->contains(IIZ)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 3439
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/CpdfRender;->allowAnnotationEdits()Z

    move-result v7

    if-nez v7, :cond_3

    .line 3440
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v7

    const v8, 0x7f040127

    invoke-static {v7, v8, v10}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_1

    .line 3442
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/CpdfRender;->allowFormFieldEdits()Z

    move-result v7

    if-nez v7, :cond_5

    .line 3443
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/CpdfRender;->isUnsupportedXfa()Z

    move-result v7

    if-eqz v7, :cond_4

    const v5, 0x7f040131

    .line 3444
    .local v5, "resID":I
    :goto_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v5, v10}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_1

    .line 3443
    .end local v5    # "resID":I
    :cond_4
    const v5, 0x7f040129

    goto :goto_2

    .line 3446
    :cond_5
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->passesReadOnlyCheck()Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 3435
    :cond_6
    add-int/lit8 v3, v3, -0x1

    goto :goto_0
.end method

.method private getCoordinates()Ljava/util/Vector;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<*>;"
        }
    .end annotation

    .prologue
    const/4 v13, 0x1

    const/4 v12, 0x0

    .line 3488
    const/4 v0, 0x0

    .line 3489
    .local v0, "coords":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v9, :cond_1

    .line 3490
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v9, v9, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    iget-object v11, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v11, v11, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v9, v10, v13, v12, v11}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v5

    .line 3491
    .local v5, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget-object v0, v5, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 3513
    .end local v5    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_0
    :goto_0
    return-object v0

    .line 3492
    :cond_1
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_3

    .line 3493
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v9, Lcom/cerience/reader/app/FreehandTool;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FreehandTool;->getDrawingPaths()Ljava/util/Vector;

    move-result-object v2

    .line 3494
    .local v2, "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_0

    .line 3495
    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8}, Ljava/util/Vector;-><init>()V

    .line 3496
    .local v8, "v":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_2

    .line 3500
    move-object v0, v8

    .line 3502
    goto :goto_0

    .line 3497
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 3498
    .local v1, "devPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {v8, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 3502
    .end local v1    # "devPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    .end local v2    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v8    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_3
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v9

    if-ne v9, v13, :cond_4

    .line 3503
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v9, Lcom/cerience/reader/app/PointSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/PointSelector;->getPoint()Landroid/graphics/Point;

    move-result-object v4

    .line 3504
    .local v4, "pagePt":Landroid/graphics/Point;
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 3505
    .local v7, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v4, Landroid/graphics/Point;->x:I

    iget v11, v4, Landroid/graphics/Point;->y:I

    invoke-direct {v9, v10, v11, v12, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v7, v9}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 3506
    move-object v0, v7

    .line 3507
    goto :goto_0

    .end local v4    # "pagePt":Landroid/graphics/Point;
    .end local v7    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_4
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    .line 3508
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v9, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/RectSelector;->getRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 3509
    .local v6, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 3510
    .restart local v7    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v7, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 3511
    move-object v0, v7

    goto :goto_0
.end method

.method private getDefaultColor(I)I
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 3573
    sparse-switch p1, :sswitch_data_0

    .line 3587
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v0

    :goto_0
    return v0

    .line 3575
    :sswitch_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getStickyNoteColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3577
    :sswitch_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getHighlightColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3579
    :sswitch_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getUnderlineColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3581
    :sswitch_3
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getCrossOutColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3583
    :sswitch_4
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getTextBoxColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3585
    :sswitch_5
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getFreehandColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3573
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x2 -> :sswitch_1
        0x3 -> :sswitch_2
        0x4 -> :sswitch_3
        0x7 -> :sswitch_4
        0x12 -> :sswitch_5
    .end sparse-switch
.end method

.method private getDefaultFillColor(I)I
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 3592
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 3593
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getTextBoxFillColor(Landroid/content/Context;)I

    move-result v0

    .line 3596
    :goto_0
    return v0

    .line 3594
    :cond_0
    const/16 v0, 0xc

    if-eq p1, v0, :cond_1

    const/16 v0, 0xd

    if-ne p1, v0, :cond_2

    .line 3595
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingFillColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 3596
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getDefaultFontSize(I)F
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 3600
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 3601
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getTextBoxFontSize(Landroid/content/Context;)F

    move-result v0

    .line 3602
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getDefaultWidth(I)F
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 3606
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 3607
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getTextBoxBorderWidth(Landroid/content/Context;)F

    move-result v0

    .line 3610
    :goto_0
    return v0

    .line 3608
    :cond_0
    const/16 v0, 0x12

    if-ne p1, v0, :cond_1

    .line 3609
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getFreehandWidth(Landroid/content/Context;)F

    move-result v0

    goto :goto_0

    .line 3610
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingWidth(Landroid/content/Context;)F

    move-result v0

    goto :goto_0
.end method

.method private getDrawingPathBBox()Lcom/cerience/reader/render/XYRect;
    .locals 12

    .prologue
    .line 5008
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v9}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_6

    .line 5009
    iget-object v9, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v9, Lcom/cerience/reader/app/FreehandTool;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FreehandTool;->getDrawingPaths()Ljava/util/Vector;

    move-result-object v0

    .line 5010
    .local v0, "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6

    .line 5011
    const v6, 0x7fffffff

    .line 5012
    .local v6, "xMin":I
    const v8, 0x7fffffff

    .line 5013
    .local v8, "yMin":I
    const/high16 v5, -0x80000000

    .line 5014
    .local v5, "xMax":I
    const/high16 v7, -0x80000000

    .line 5015
    .local v7, "yMax":I
    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_1

    .line 5025
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    sub-int v10, v5, v6

    sub-int v11, v7, v8

    invoke-direct {v9, v6, v8, v10, v11}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 5028
    .end local v0    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v5    # "xMax":I
    .end local v6    # "xMin":I
    .end local v7    # "yMax":I
    .end local v8    # "yMin":I
    :goto_0
    return-object v9

    .line 5016
    .restart local v0    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .restart local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .restart local v5    # "xMax":I
    .restart local v6    # "xMin":I
    .restart local v7    # "yMax":I
    .restart local v8    # "yMin":I
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Vector;

    .line 5017
    .local v4, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "iter2":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 5018
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/XYPoint;

    .line 5019
    .local v3, "point":Lcom/cerience/reader/render/XYPoint;
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    if-le v6, v9, :cond_3

    iget v6, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 5020
    :cond_3
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    if-le v8, v9, :cond_4

    iget v8, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 5021
    :cond_4
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ge v5, v9, :cond_5

    iget v5, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 5022
    :cond_5
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ge v7, v9, :cond_2

    iget v7, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_1

    .line 5028
    .end local v0    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    .end local v2    # "iter2":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    .end local v3    # "point":Lcom/cerience/reader/render/XYPoint;
    .end local v4    # "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    .end local v5    # "xMax":I
    .end local v6    # "xMin":I
    .end local v7    # "yMax":I
    .end local v8    # "yMin":I
    :cond_6
    const/4 v9, 0x0

    goto :goto_0
.end method

.method private getFirstVisibleLink()I
    .locals 3

    .prologue
    .line 3188
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3189
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView$LinkRects;->size()I

    move-result v1

    .line 3190
    .local v1, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_2

    .line 3195
    .end local v0    # "i":I
    .end local v1    # "size":I
    :cond_0
    const/4 v0, -0x1

    :cond_1
    return v0

    .line 3191
    .restart local v0    # "i":I
    .restart local v1    # "size":I
    :cond_2
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/RenderView;->isLinkVisible(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 3190
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private getFitZoomLevel(Lcom/cerience/reader/render/XYRect;)I
    .locals 3
    .param p1, "pageRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1337
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/RenderContext;->calcFitZoomLevel(II)I

    move-result v0

    .line 1338
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    .line 1337
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private getLinkFromEvent(Landroid/view/MotionEvent;)I
    .locals 9
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, -0x1

    .line 3199
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v7, :cond_0

    .line 3200
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    .line 3201
    .local v5, "x":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    .line 3202
    .local v6, "y":F
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-direct {p0, v7}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    .line 3203
    .local v3, "matrix":Landroid/graphics/Matrix;
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 3204
    .local v1, "curRect":Landroid/graphics/RectF;
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getFirstVisibleLink()I

    move-result v0

    .line 3205
    .local v0, "curLink":I
    :goto_0
    if-ne v0, v8, :cond_1

    .end local v0    # "curLink":I
    .end local v1    # "curRect":Landroid/graphics/RectF;
    .end local v3    # "matrix":Landroid/graphics/Matrix;
    .end local v5    # "x":F
    .end local v6    # "y":F
    :cond_0
    move v0, v8

    .line 3215
    :goto_1
    return v0

    .line 3206
    .restart local v0    # "curLink":I
    .restart local v1    # "curRect":Landroid/graphics/RectF;
    .restart local v3    # "matrix":Landroid/graphics/Matrix;
    .restart local v5    # "x":F
    .restart local v6    # "y":F
    :cond_1
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v7, v0}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v4

    .line 3207
    .local v4, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget-object v7, v4, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :cond_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_3

    .line 3212
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/RenderView;->getNextVisibleLink(I)I

    move-result v0

    goto :goto_0

    .line 3208
    :cond_3
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v7}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 3209
    invoke-virtual {v1, v5, v6}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1
.end method

.method private getMatrix(I)Landroid/graphics/Matrix;
    .locals 5
    .param p1, "pageNum"    # I

    .prologue
    .line 1179
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1180
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 1181
    .local v1, "matrix":Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_1

    .line 1183
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1197
    :cond_0
    :goto_0
    return-object v1

    .line 1186
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v4, v4, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1187
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1188
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    if-nez v2, :cond_2

    .line 1189
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 1190
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_3

    .line 1191
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 1192
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v3, 0xb4

    if-ne v2, v3, :cond_4

    .line 1193
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_0

    .line 1194
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v3, 0x10e

    if-ne v2, v3, :cond_0

    .line 1195
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_0
.end method

.method private getNewViewLevel(IZ)I
    .locals 4
    .param p1, "curLevel"    # I
    .param p2, "zoomIn"    # Z

    .prologue
    const/4 v2, -0x1

    .line 1202
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_2

    .line 1203
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v3, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    .line 1204
    .local v1, "viewLevels":[I
    if-ne p1, v2, :cond_0

    .line 1205
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget p1, v3, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    .line 1211
    :cond_0
    :goto_0
    if-eqz p2, :cond_5

    .line 1213
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_1
    array-length v3, v1

    if-lt v0, v3, :cond_3

    .line 1228
    :cond_1
    :goto_2
    return v2

    .line 1207
    .end local v0    # "i":I
    .end local v1    # "viewLevels":[I
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getSortedZoomPercents()[I

    move-result-object v1

    .line 1208
    .restart local v1    # "viewLevels":[I
    if-ne p1, v2, :cond_0

    .line 1209
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget p1, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_0

    .line 1214
    .restart local v0    # "i":I
    :cond_3
    aget v3, v1, v0

    if-le v3, p1, :cond_4

    .line 1215
    aget v2, v1, v0

    goto :goto_2

    .line 1213
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1219
    .end local v0    # "i":I
    :cond_5
    array-length v3, v1

    add-int/lit8 v0, v3, -0x2

    .restart local v0    # "i":I
    :goto_3
    if-ltz v0, :cond_1

    .line 1220
    aget v3, v1, v0

    if-ge v3, p1, :cond_7

    .line 1222
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v2, :cond_6

    if-nez v0, :cond_6

    .line 1223
    const/4 v2, 0x0

    goto :goto_2

    .line 1224
    :cond_6
    aget v2, v1, v0

    goto :goto_2

    .line 1219
    :cond_7
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method private getNextVisibleLink(I)I
    .locals 4
    .param p1, "curLink"    # I

    .prologue
    const/4 v2, -0x1

    .line 3219
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v3

    if-eqz v3, :cond_0

    if-eq p1, v2, :cond_0

    .line 3220
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView$LinkRects;->size()I

    move-result v1

    .line 3221
    .local v1, "size":I
    add-int/lit8 v0, p1, 0x1

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_2

    .end local v0    # "i":I
    .end local v1    # "size":I
    :cond_0
    move v0, v2

    .line 3226
    :cond_1
    return v0

    .line 3222
    .restart local v0    # "i":I
    .restart local v1    # "size":I
    :cond_2
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/RenderView;->isLinkVisible(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 3221
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private getNextVisibleLink(II)I
    .locals 25
    .param p1, "curLink"    # I
    .param p2, "direction"    # I

    .prologue
    .line 3230
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v23

    if-nez v23, :cond_1

    .line 3231
    const/4 v14, -0x1

    .line 3381
    :cond_0
    :goto_0
    return v14

    .line 3233
    :cond_1
    const/4 v14, -0x1

    .line 3234
    .local v14, "nextLink":I
    const/4 v15, -0x1

    .line 3240
    .local v15, "nextLocalLink":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/app/RenderView$LinkRects;->size()I

    move-result v18

    .line 3241
    .local v18, "size":I
    if-nez v18, :cond_2

    .line 3242
    const/4 v14, -0x1

    goto :goto_0

    .line 3243
    :cond_2
    const/16 v23, -0x1

    move/from16 v0, p1

    move/from16 v1, v23

    if-ne v0, v1, :cond_7

    .line 3248
    const/16 v23, 0x3

    move/from16 v0, p2

    move/from16 v1, v23

    if-eq v0, v1, :cond_3

    const/16 v23, 0x4

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_6

    .line 3249
    :cond_3
    const/4 v4, 0x0

    .local v4, "curBottom":I
    move v8, v4

    .local v8, "curTop":I
    move v7, v4

    .local v7, "curRight":I
    move v5, v4

    .line 3271
    .local v5, "curLeft":I
    :goto_1
    const v2, 0x7fffffff

    .line 3272
    .local v2, "best":I
    const v3, 0x7fffffff

    .line 3276
    .local v3, "bestLocal":I
    const/16 v23, 0x1

    move/from16 v0, p2

    move/from16 v1, v23

    if-eq v0, v1, :cond_4

    const/16 v23, 0x3

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_f

    .line 3278
    :cond_4
    const/16 v13, 0x1c2

    .line 3279
    .local v13, "maxVertDist":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    move/from16 v0, v18

    if-lt v11, v0, :cond_b

    .line 3377
    .end local v13    # "maxVertDist":I
    :cond_5
    const/16 v23, -0x1

    move/from16 v0, v23

    if-ne v14, v0, :cond_0

    .line 3379
    move v14, v15

    goto :goto_0

    .line 3251
    .end local v2    # "best":I
    .end local v3    # "bestLocal":I
    .end local v4    # "curBottom":I
    .end local v5    # "curLeft":I
    .end local v7    # "curRight":I
    .end local v8    # "curTop":I
    .end local v11    # "i":I
    :cond_6
    const v4, 0x7fffffff

    .restart local v4    # "curBottom":I
    move v8, v4

    .restart local v8    # "curTop":I
    move v7, v4

    .restart local v7    # "curRight":I
    move v5, v4

    .line 3253
    .restart local v5    # "curLeft":I
    goto :goto_1

    .line 3254
    .end local v4    # "curBottom":I
    .end local v5    # "curLeft":I
    .end local v7    # "curRight":I
    .end local v8    # "curTop":I
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v6

    .line 3255
    .local v6, "curPageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/cerience/reader/app/RenderView;->getVisibleRects(Lcom/cerience/reader/blocker/PageRect;)Ljava/util/Vector;

    move-result-object v22

    .line 3256
    .local v22, "visibleRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual/range {v22 .. v22}, Ljava/util/Vector;->size()I

    move-result v23

    if-nez v23, :cond_a

    .line 3257
    const/16 v23, 0x3

    move/from16 v0, p2

    move/from16 v1, v23

    if-eq v0, v1, :cond_8

    const/16 v23, 0x4

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_9

    .line 3258
    :cond_8
    const/4 v4, 0x0

    .restart local v4    # "curBottom":I
    move v8, v4

    .restart local v8    # "curTop":I
    move v7, v4

    .restart local v7    # "curRight":I
    move v5, v4

    .line 3259
    .restart local v5    # "curLeft":I
    goto :goto_1

    .line 3260
    .end local v4    # "curBottom":I
    .end local v5    # "curLeft":I
    .end local v7    # "curRight":I
    .end local v8    # "curTop":I
    :cond_9
    const v4, 0x7fffffff

    .restart local v4    # "curBottom":I
    move v8, v4

    .restart local v8    # "curTop":I
    move v7, v4

    .restart local v7    # "curRight":I
    move v5, v4

    .line 3262
    .restart local v5    # "curLeft":I
    goto :goto_1

    .line 3263
    .end local v4    # "curBottom":I
    .end local v5    # "curLeft":I
    .end local v7    # "curRight":I
    .end local v8    # "curTop":I
    :cond_a
    const/16 v23, 0x0

    invoke-virtual/range {v22 .. v23}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/render/XYRect;

    .line 3264
    .local v9, "curUserRect":Lcom/cerience/reader/render/XYRect;
    iget v5, v9, Lcom/cerience/reader/render/XYRect;->x:I

    .line 3265
    .restart local v5    # "curLeft":I
    iget v0, v9, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    iget v0, v9, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v24, v0

    add-int v7, v23, v24

    .line 3266
    .restart local v7    # "curRight":I
    iget v8, v9, Lcom/cerience/reader/render/XYRect;->y:I

    .line 3267
    .restart local v8    # "curTop":I
    iget v0, v9, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    iget v0, v9, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v4, v23, v24

    .restart local v4    # "curBottom":I
    goto/16 :goto_1

    .line 3280
    .end local v6    # "curPageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v9    # "curUserRect":Lcom/cerience/reader/render/XYRect;
    .end local v22    # "visibleRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v2    # "best":I
    .restart local v3    # "bestLocal":I
    .restart local v11    # "i":I
    .restart local v13    # "maxVertDist":I
    :cond_b
    move-object/from16 v0, p0

    invoke-direct {v0, v11}, Lcom/cerience/reader/app/RenderView;->isLinkVisible(I)Z

    move-result v23

    if-eqz v23, :cond_c

    .line 3281
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-virtual {v0, v11}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v17

    .line 3282
    .local v17, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v23, v0

    const/16 v24, 0x0

    invoke-virtual/range {v23 .. v24}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/cerience/reader/render/XYRect;

    .line 3287
    .local v20, "tempRect":Lcom/cerience/reader/render/XYRect;
    const/16 v23, 0x1

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_d

    .line 3288
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v24, v0

    add-int v23, v23, v24

    sub-int v10, v5, v23

    .line 3290
    .local v10, "dist":I
    :goto_3
    if-lez v10, :cond_c

    .line 3292
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v0, v4, :cond_e

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v23, v23, v24

    move/from16 v0, v23

    if-ge v8, v0, :cond_e

    .line 3293
    if-ge v10, v2, :cond_c

    .line 3294
    move v2, v10

    .line 3295
    move v14, v11

    .line 3279
    .end local v10    # "dist":I
    .end local v17    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    :cond_c
    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_2

    .line 3289
    .restart local v17    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .restart local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    :cond_d
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    sub-int v10, v23, v7

    .restart local v10    # "dist":I
    goto :goto_3

    .line 3299
    :cond_e
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v23, v23, v8

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(I)I

    move-result v21

    .line 3301
    .local v21, "vertDist":I
    div-int/lit8 v23, v10, 0x2

    move/from16 v0, v21

    move/from16 v1, v23

    if-ge v0, v1, :cond_c

    move/from16 v0, v21

    if-ge v0, v13, :cond_c

    .line 3304
    mul-int/lit8 v23, v21, 0x2

    add-int v10, v10, v23

    .line 3305
    if-ge v10, v3, :cond_c

    .line 3306
    move v3, v10

    .line 3307
    move v15, v11

    goto :goto_4

    .line 3315
    .end local v10    # "dist":I
    .end local v11    # "i":I
    .end local v13    # "maxVertDist":I
    .end local v17    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    .end local v21    # "vertDist":I
    :cond_f
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_5
    move/from16 v0, v18

    if-ge v11, v0, :cond_5

    .line 3318
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-virtual {v0, v11}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v17

    .line 3319
    .restart local v17    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Lcom/cerience/reader/app/RenderView;->getVisibleRects(Lcom/cerience/reader/blocker/PageRect;)Ljava/util/Vector;

    move-result-object v22

    .line 3320
    .restart local v22    # "visibleRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual/range {v22 .. v22}, Ljava/util/Vector;->size()I

    move-result v16

    .line 3321
    .local v16, "numRects":I
    if-lez v16, :cond_11

    .line 3322
    const/16 v20, 0x0

    .line 3323
    .restart local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    const/high16 v10, -0x80000000

    .line 3324
    .restart local v10    # "dist":I
    const/high16 v19, -0x80000000

    .line 3325
    .local v19, "tempBottom":I
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_6
    move/from16 v0, v16

    if-lt v12, v0, :cond_12

    .line 3347
    :cond_10
    if-lez v10, :cond_11

    .line 3348
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_17

    .line 3350
    const/16 v23, 0x4

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_16

    .line 3352
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-le v4, v0, :cond_17

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-lt v5, v0, :cond_17

    .line 3315
    .end local v10    # "dist":I
    .end local v12    # "j":I
    .end local v19    # "tempBottom":I
    .end local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    :cond_11
    :goto_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 3326
    .restart local v10    # "dist":I
    .restart local v12    # "j":I
    .restart local v19    # "tempBottom":I
    .restart local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    :cond_12
    move-object/from16 v0, v22

    invoke-virtual {v0, v12}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v20

    .end local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    check-cast v20, Lcom/cerience/reader/render/XYRect;

    .line 3327
    .restart local v20    # "tempRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v19, v23, v24

    .line 3331
    const/16 v23, 0x4

    move/from16 v0, p2

    move/from16 v1, v23

    if-ne v0, v1, :cond_14

    .line 3336
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_13

    .line 3337
    sub-int v10, v19, v8

    .line 3345
    :goto_8
    if-gtz v10, :cond_10

    .line 3325
    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    .line 3338
    :cond_13
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v10, v23, v8

    .line 3339
    goto :goto_8

    .line 3340
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v23, v0

    if-eqz v23, :cond_15

    .line 3341
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v10, v4, v23

    goto :goto_8

    .line 3342
    :cond_15
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v10, v8, v23

    goto :goto_8

    .line 3356
    :cond_16
    move/from16 v0, v19

    if-ge v8, v0, :cond_17

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-le v5, v0, :cond_11

    .line 3360
    :cond_17
    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v0, v7, :cond_18

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v24, v0

    add-int v23, v23, v24

    move/from16 v0, v23

    if-le v0, v5, :cond_18

    .line 3362
    if-ge v10, v2, :cond_11

    .line 3363
    move v2, v10

    .line 3364
    move v14, v11

    .line 3366
    goto/16 :goto_7

    .line 3368
    :cond_18
    if-ge v10, v3, :cond_11

    .line 3369
    move v3, v10

    .line 3370
    move v15, v11

    goto/16 :goto_7
.end method

.method private getRepliGoVersion()Ljava/lang/String;
    .locals 2

    .prologue
    .line 656
    const/4 v0, 0x0

    .line 657
    .local v0, "rrVersion":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Utils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 658
    return-object v0
.end method

.method private getSortedZoomPercents()[I
    .locals 7

    .prologue
    .line 1319
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 1320
    .local v5, "zoomPercents":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v3

    .line 1321
    .local v3, "wpzl":I
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v6}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result v0

    .line 1322
    .local v0, "fwzl":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1323
    add-int/lit16 v6, v3, 0xc8

    if-le v0, v6, :cond_0

    .line 1324
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1325
    :cond_0
    add-int/lit16 v2, v0, 0xc8

    .line 1326
    .local v2, "minzl":I
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    array-length v6, v6

    if-lt v1, v6, :cond_1

    .line 1330
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v6

    new-array v4, v6, [I

    .line 1331
    .local v4, "zoomArray":[I
    const/4 v1, 0x0

    :goto_1
    array-length v6, v4

    if-lt v1, v6, :cond_3

    .line 1333
    return-object v4

    .line 1327
    .end local v4    # "zoomArray":[I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    aget v6, v6, v1

    if-le v6, v2, :cond_2

    .line 1328
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    aget v6, v6, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1326
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1332
    .restart local v4    # "zoomArray":[I
    :cond_3
    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v4, v1

    .line 1331
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private getToolColor(I)I
    .locals 5
    .param p1, "type"    # I

    .prologue
    const/4 v4, 0x2

    .line 4651
    const/high16 v1, -0x1000000

    .line 4652
    .local v1, "color":I
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v2, :cond_2

    .line 4653
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4654
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-ne p1, v4, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 4666
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_0
    :goto_0
    return v1

    .line 4654
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    goto :goto_0

    .line 4655
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/FreehandTool;

    if-eqz v2, :cond_3

    .line 4656
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getFreehandColor(Landroid/content/Context;)I

    move-result v1

    .line 4657
    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/RectSelector;

    if-eqz v2, :cond_5

    .line 4658
    if-ne p1, v4, :cond_4

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getDrawingFillColor(Landroid/content/Context;)I

    move-result v1

    .line 4659
    :goto_1
    goto :goto_0

    .line 4658
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v1

    goto :goto_1

    .line 4659
    :cond_5
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_6

    .line 4660
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getHighlightColor(Landroid/content/Context;)I

    move-result v1

    .line 4661
    goto :goto_0

    :cond_6
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v2, v4, :cond_7

    .line 4662
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getUnderlineColor(Landroid/content/Context;)I

    move-result v1

    .line 4663
    goto :goto_0

    :cond_7
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 4664
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getCrossOutColor(Landroid/content/Context;)I

    move-result v1

    goto :goto_0
.end method

.method private getVisibleRects(Lcom/cerience/reader/blocker/PageRect;)Ljava/util/Vector;
    .locals 12
    .param p1, "pageRect"    # Lcom/cerience/reader/blocker/PageRect;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/blocker/PageRect;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    const/high16 v11, 0x40000000    # 2.0f

    const/4 v10, 0x0

    .line 3614
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 3615
    .local v7, "visRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v8, :cond_0

    .line 3616
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v0, v10, v10, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3617
    .local v0, "clientRect":Landroid/graphics/RectF;
    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v8, v8, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-direct {p0, v8}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    .line 3618
    .local v3, "matrix":Landroid/graphics/Matrix;
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 3619
    .local v1, "curRect":Landroid/graphics/RectF;
    iget-object v6, p1, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    .line 3620
    .local v6, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v4

    .line 3621
    .local v4, "numRects":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v4, :cond_1

    .line 3632
    .end local v0    # "clientRect":Landroid/graphics/RectF;
    .end local v1    # "curRect":Landroid/graphics/RectF;
    .end local v2    # "i":I
    .end local v3    # "matrix":Landroid/graphics/Matrix;
    .end local v4    # "numRects":I
    .end local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_0
    return-object v7

    .line 3622
    .restart local v0    # "clientRect":Landroid/graphics/RectF;
    .restart local v1    # "curRect":Landroid/graphics/RectF;
    .restart local v2    # "i":I
    .restart local v3    # "matrix":Landroid/graphics/Matrix;
    .restart local v4    # "numRects":I
    .restart local v6    # "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_1
    invoke-virtual {v6, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/render/XYRect;

    .line 3623
    .local v5, "rect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v5}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v8

    invoke-virtual {v3, v1, v8}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 3624
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 3627
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v8

    cmpl-float v8, v8, v11

    if-lez v8, :cond_2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v8

    cmpl-float v8, v8, v11

    if-lez v8, :cond_2

    .line 3628
    invoke-virtual {v7, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 3621
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private getWModes()Ljava/util/Vector;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    .line 3565
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v1, :cond_0

    .line 3566
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 3567
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget-object v1, v0, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    .line 3569
    .end local v0    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private getZoomLevel()I
    .locals 2

    .prologue
    .line 1342
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-nez v0, :cond_0

    .line 1343
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v0

    .line 1350
    :goto_0
    return v0

    .line 1344
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1345
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result v0

    goto :goto_0

    .line 1346
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1347
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcFitHeightZoomLevel()I

    move-result v0

    goto :goto_0

    .line 1348
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 1349
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcFitPortraitZoomLevel()I

    move-result v0

    goto :goto_0

    .line 1350
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_0
.end method

.method private goToLink(I)V
    .locals 12
    .param p1, "curLink"    # I

    .prologue
    const/16 v2, 0xa

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 3388
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v9

    .line 3389
    .local v9, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget v0, v9, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v6, 0x3

    if-ne v0, v6, :cond_6

    .line 3390
    iget-object v0, v9, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    instance-of v0, v0, Lcom/cerience/reader/pdf/LinkGoTo;

    if-eqz v0, :cond_1

    .line 3391
    new-instance v11, Lcom/cerience/reader/app/LinkTarget;

    iget-object v0, v9, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    check-cast v0, Lcom/cerience/reader/pdf/LinkGoTo;

    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-direct {v11, v0, v6}, Lcom/cerience/reader/app/LinkTarget;-><init>(Lcom/cerience/reader/pdf/LinkGoTo;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 3392
    .local v11, "target":Lcom/cerience/reader/app/LinkTarget;
    invoke-virtual {v11}, Lcom/cerience/reader/app/LinkTarget;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3393
    invoke-virtual {v11}, Lcom/cerience/reader/app/LinkTarget;->getPageNum()I

    move-result v1

    .line 3394
    .local v1, "destPageNum":I
    invoke-virtual {v11}, Lcom/cerience/reader/app/LinkTarget;->getScrollPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v3

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 3421
    .end local v1    # "destPageNum":I
    .end local v11    # "target":Lcom/cerience/reader/app/LinkTarget;
    :cond_0
    :goto_0
    return-void

    .line 3396
    :cond_1
    iget-object v0, v9, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    instance-of v0, v0, Lcom/cerience/reader/pdf/LinkNamed;

    if-eqz v0, :cond_0

    .line 3398
    iget-object v0, v9, Lcom/cerience/reader/blocker/PageRect;->link:Lcom/cerience/reader/pdf/LinkAction;

    check-cast v0, Lcom/cerience/reader/pdf/LinkNamed;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/LinkNamed;->getName()Ljava/lang/String;

    move-result-object v10

    .line 3399
    .local v10, "str":Ljava/lang/String;
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 3400
    .local v3, "num":I
    const-string v0, "FirstPage"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3401
    const/4 v3, 0x1

    .line 3411
    :cond_2
    :goto_1
    :try_start_0
    new-instance v5, Lcom/cerience/reader/render/XYPoint;

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getPageHeight(I)I

    move-result v2

    invoke-direct {v5, v0, v2}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 3412
    .local v5, "pt":Lcom/cerience/reader/render/XYPoint;
    const/16 v4, 0xa

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/BadPageNumException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 3413
    .end local v5    # "pt":Lcom/cerience/reader/render/XYPoint;
    :catch_0
    move-exception v8

    .line 3415
    .local v8, "e":Lcom/cerience/reader/pdf/BadPageNumException;
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/BadPageNumException;->printStackTrace()V

    goto :goto_0

    .line 3402
    .end local v8    # "e":Lcom/cerience/reader/pdf/BadPageNumException;
    :cond_3
    const-string v0, "PrevPage"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3403
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 3404
    goto :goto_1

    :cond_4
    const-string v0, "NextPage"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3405
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 3406
    goto :goto_1

    :cond_5
    const-string v0, "LastPage"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3407
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v3

    goto :goto_1

    .line 3418
    .end local v3    # "num":I
    .end local v10    # "str":Ljava/lang/String;
    :cond_6
    iget v0, v9, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    .line 3419
    iget-object v0, v9, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->gotoURI(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private inFlingToPageMode()Z
    .locals 1

    .prologue
    .line 3636
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private inFlingToReadMode()Z
    .locals 1

    .prologue
    .line 3640
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isFitHeightZoomLevel()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 3644
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    .line 3645
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->calcFitHeightZoomLevel()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 3644
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isFitPageZoomLevel()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 3649
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    .line 3650
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 3649
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isFitPortraitZoomLevel()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 3654
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 3655
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->calcFitPortraitZoomLevel()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 3654
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isFitWidthZoomLevel()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 3659
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    .line 3660
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eq v1, v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 3659
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isHorizontalLayout()Z
    .locals 1

    .prologue
    .line 3668
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->isHorizontalLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isLinkVisible(I)Z
    .locals 9
    .param p1, "curLink"    # I

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    const/4 v7, 0x0

    .line 3672
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView$LinkRects;->haveLinks()Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, -0x1

    if-eq p1, v5, :cond_1

    .line 3673
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v0, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 3674
    .local v0, "clientRect":Landroid/graphics/RectF;
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-direct {p0, v5}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v3

    .line 3675
    .local v3, "matrix":Landroid/graphics/Matrix;
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 3676
    .local v1, "curRect":Landroid/graphics/RectF;
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/app/RenderView$LinkRects;->getRect(I)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v4

    .line 3677
    .local v4, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    iget-object v5, v4, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-nez v5, :cond_2

    .line 3687
    .end local v0    # "clientRect":Landroid/graphics/RectF;
    .end local v1    # "curRect":Landroid/graphics/RectF;
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .end local v3    # "matrix":Landroid/graphics/Matrix;
    .end local v4    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_1
    const/4 v5, 0x0

    :goto_0
    return v5

    .line 3678
    .restart local v0    # "clientRect":Landroid/graphics/RectF;
    .restart local v1    # "curRect":Landroid/graphics/RectF;
    .restart local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v3    # "matrix":Landroid/graphics/Matrix;
    .restart local v4    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_2
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v5}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 3679
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 3682
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v5

    cmpl-float v5, v5, v8

    if-lez v5, :cond_0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    cmpl-float v5, v5, v8

    if-lez v5, :cond_0

    .line 3683
    const/4 v5, 0x1

    goto :goto_0
.end method

.method private isOverlayingScrollBars()Z
    .locals 1

    .prologue
    .line 2995
    const/4 v0, 0x1

    return v0
.end method

.method private isPageTurnAnimated(I)Z
    .locals 6
    .param p1, "pageNum"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 3691
    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->pageTurnEnabled:Z

    .line 3692
    .local v1, "enabled":Z
    if-eqz v1, :cond_3

    .line 3693
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v4, :cond_1

    .line 3702
    :cond_0
    :goto_0
    return v2

    .line 3698
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4, p1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 3699
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v5

    if-gt v4, v5, :cond_2

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v5

    if-le v4, v5, :cond_0

    :cond_2
    move v2, v3

    goto :goto_0

    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_3
    move v2, v3

    .line 3702
    goto :goto_0
.end method

.method private isTrackBallSlop(III)Z
    .locals 3
    .param p1, "hint"    # I
    .param p2, "dx"    # I
    .param p3, "dy"    # I

    .prologue
    const/4 v2, 0x3

    const/4 v0, 0x0

    .line 1470
    const/4 v1, 0x6

    if-ne p1, v1, :cond_a

    .line 1471
    if-lez p2, :cond_6

    .line 1472
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    if-gez v1, :cond_0

    .line 1473
    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    .line 1474
    :cond_0
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    .line 1480
    :cond_1
    :goto_0
    if-lez p3, :cond_8

    .line 1481
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    if-gez v1, :cond_2

    .line 1482
    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    .line 1483
    :cond_2
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    .line 1489
    :cond_3
    :goto_1
    if-eqz p2, :cond_4

    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-lt v1, v2, :cond_5

    .line 1490
    :cond_4
    if-eqz p3, :cond_a

    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v2, :cond_a

    .line 1491
    :cond_5
    const/4 v0, 0x1

    .line 1494
    :goto_2
    return v0

    .line 1475
    :cond_6
    if-gez p2, :cond_1

    .line 1476
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    if-lez v1, :cond_7

    .line 1477
    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    .line 1478
    :cond_7
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    goto :goto_0

    .line 1484
    :cond_8
    if-gez p3, :cond_3

    .line 1485
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    if-lez v1, :cond_9

    .line 1486
    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    .line 1487
    :cond_9
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    goto :goto_1

    .line 1493
    :cond_a
    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaY:I

    iput v0, p0, Lcom/cerience/reader/app/RenderView;->trackBallDeltaX:I

    goto :goto_2
.end method

.method private isVerticalLayout()Z
    .locals 1

    .prologue
    .line 3706
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private moveSelectionCursor(II)V
    .locals 11
    .param p1, "deltaX"    # I
    .param p2, "deltaY"    # I

    .prologue
    const/4 v3, 0x0

    .line 4585
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v9

    .line 4586
    .local v9, "screenPt":Landroid/graphics/Point;
    iget v0, v9, Landroid/graphics/Point;->x:I

    add-int/2addr v0, p1

    iput v0, v9, Landroid/graphics/Point;->x:I

    .line 4587
    iget v0, v9, Landroid/graphics/Point;->y:I

    add-int/2addr v0, p2

    iput v0, v9, Landroid/graphics/Point;->y:I

    .line 4588
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v1, v9, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget v2, v9, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v8

    .line 4589
    .local v8, "pagePt":Landroid/graphics/Point;
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v10

    .line 4590
    .local v10, "userRect":Lcom/cerience/reader/render/XYRect;
    iget v0, v8, Landroid/graphics/Point;->x:I

    if-gez v0, :cond_0

    .line 4591
    iput v3, v8, Landroid/graphics/Point;->x:I

    .line 4592
    :cond_0
    iget v0, v8, Landroid/graphics/Point;->y:I

    if-gez v0, :cond_1

    .line 4593
    iput v3, v8, Landroid/graphics/Point;->y:I

    .line 4594
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v1, 0xb4

    if-ne v0, v1, :cond_a

    .line 4595
    :cond_2
    iget v0, v8, Landroid/graphics/Point;->x:I

    iget v1, v10, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v0, v1, :cond_3

    .line 4596
    iget v0, v10, Lcom/cerience/reader/render/XYRect;->width:I

    iput v0, v8, Landroid/graphics/Point;->x:I

    .line 4597
    :cond_3
    iget v0, v8, Landroid/graphics/Point;->y:I

    iget v1, v10, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v0, v1, :cond_4

    .line 4598
    iget v0, v10, Lcom/cerience/reader/render/XYRect;->height:I

    iput v0, v8, Landroid/graphics/Point;->y:I

    .line 4605
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v1, v8, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 4606
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v1, v8, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/graphics/Point;->y:I

    .line 4607
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_5

    .line 4609
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move v5, v3

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Lcom/cerience/reader/pdf/CpdfRender;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 4613
    :cond_5
    iget v0, v9, Landroid/graphics/Point;->x:I

    if-ltz v0, :cond_6

    iget v0, v9, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v1

    if-le v0, v1, :cond_7

    .line 4614
    :cond_6
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 4615
    :cond_7
    iget v0, v9, Landroid/graphics/Point;->y:I

    if-ltz v0, :cond_8

    iget v0, v9, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v1

    if-le v0, v1, :cond_9

    .line 4616
    :cond_8
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v1, p2

    iput v1, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 4617
    :cond_9
    const/4 v0, 0x0

    invoke-direct {p0, v0, v3}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 4618
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 4619
    return-void

    .line 4600
    :cond_a
    iget v0, v8, Landroid/graphics/Point;->x:I

    iget v1, v10, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v0, v1, :cond_b

    .line 4601
    iget v0, v10, Lcom/cerience/reader/render/XYRect;->height:I

    iput v0, v8, Landroid/graphics/Point;->x:I

    .line 4602
    :cond_b
    iget v0, v8, Landroid/graphics/Point;->y:I

    iget v1, v10, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v0, v1, :cond_4

    .line 4603
    iget v0, v10, Lcom/cerience/reader/render/XYRect;->width:I

    iput v0, v8, Landroid/graphics/Point;->y:I

    goto :goto_0
.end method

.method private navigateBack()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 5116
    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->historyEnabled:Z

    if-nez v1, :cond_0

    .line 5133
    :goto_0
    return-void

    .line 5119
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->history:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;

    .line 5120
    .local v0, "hi":Lcom/cerience/reader/app/RenderView$HistoryInfo;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->readMode:Z

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 5121
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v1, :cond_1

    .line 5122
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->viewLevel:I

    iput v2, v1, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    .line 5125
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    const/4 v2, 0x7

    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v3, v4}, Lcom/cerience/reader/render/XYPoint;-><init>(Lcom/cerience/reader/render/XYPoint;)V

    invoke-virtual {v1, v2, v3, v5}, Lcom/cerience/reader/blocker/Location;->set(ILjava/lang/Object;I)V

    .line 5129
    :goto_1
    iget v1, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->pageNum:I

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->scroll:Lcom/cerience/reader/render/XYPoint;

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v5, v3}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 5131
    iget v1, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->activeLink:I

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    .line 5132
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0

    .line 5127
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;->viewLevel:I

    iput v2, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_1
.end method

.method private passesReadOnlyCheck()Z
    .locals 4

    .prologue
    .line 3776
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3777
    .local v1, "file":Ljava/io/File;
    iget-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->passedReadOnlyCheck:Z

    if-nez v2, :cond_0

    .line 3778
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->isReadOnly(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3780
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3781
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v2, 0x7f040025

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 3782
    const v2, 0x7f040123

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 3783
    const v2, 0x7f0400ed

    new-instance v3, Lcom/cerience/reader/app/RenderView$12;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/RenderView$12;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3788
    const v2, 0x7f0400c8

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3789
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3794
    .end local v0    # "dlg":Landroid/app/AlertDialog$Builder;
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->passedReadOnlyCheck:Z

    return v2

    .line 3791
    :cond_1
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->passedReadOnlyCheck:Z

    goto :goto_0
.end method

.method private saveHistory()V
    .locals 9

    .prologue
    .line 5107
    iget-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->historyEnabled:Z

    if-nez v0, :cond_0

    .line 5113
    :goto_0
    return-void

    .line 5110
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 5111
    .local v7, "devRect":Lcom/cerience/reader/render/XYRect;
    new-instance v5, Lcom/cerience/reader/render/XYPoint;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v1, v7, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v7, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    invoke-direct {v5, v0, v1}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 5112
    .local v5, "scrollPt":Lcom/cerience/reader/render/XYPoint;
    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->history:Ljava/util/Stack;

    new-instance v0, Lcom/cerience/reader/app/RenderView$HistoryInfo;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v1, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    :goto_1
    iget v6, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/RenderView$HistoryInfo;-><init>(Lcom/cerience/reader/app/RenderView;IZILcom/cerience/reader/render/XYPoint;I)V

    invoke-virtual {v8, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_1
.end method

.method private setToolColor(II)V
    .locals 6
    .param p1, "type"    # I
    .param p2, "color"    # I

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v3, 0x2

    .line 4670
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v2, :cond_a

    .line 4671
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4672
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-ne p1, v3, :cond_1

    .line 4673
    invoke-virtual {v0, p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->setFillColor(I)V

    .line 4677
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    .line 4678
    .local v1, "annotType":I
    if-ne v1, v4, :cond_2

    .line 4679
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setStickyNoteColor(Landroid/content/Context;I)V

    .line 4718
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v1    # "annotType":I
    :cond_0
    :goto_1
    return-void

    .line 4675
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_1
    invoke-virtual {v0, p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->setForeColor(I)V

    goto :goto_0

    .line 4680
    .restart local v1    # "annotType":I
    :cond_2
    if-ne v1, v3, :cond_3

    .line 4681
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setHighlightColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4682
    :cond_3
    if-ne v1, v5, :cond_4

    .line 4683
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setUnderlineColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4684
    :cond_4
    const/4 v2, 0x4

    if-ne v1, v2, :cond_5

    .line 4685
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setCrossOutColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4686
    :cond_5
    const/4 v2, 0x7

    if-ne v1, v2, :cond_7

    .line 4687
    if-ne p1, v3, :cond_6

    .line 4688
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setTextBoxFillColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4690
    :cond_6
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setTextBoxColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4692
    :cond_7
    const/16 v2, 0x12

    if-ne v1, v2, :cond_8

    .line 4693
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setFreehandColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4695
    :cond_8
    if-ne p1, v3, :cond_9

    .line 4696
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setDrawingFillColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4698
    :cond_9
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setDrawingColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4701
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v1    # "annotType":I
    :cond_a
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/FreehandTool;

    if-eqz v2, :cond_b

    .line 4702
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setFreehandColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4703
    :cond_b
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v2, v2, Lcom/cerience/reader/app/RectSelector;

    if-eqz v2, :cond_d

    .line 4704
    if-ne p1, v3, :cond_c

    .line 4705
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {v2, p2}, Lcom/cerience/reader/app/RectSelector;->setFillColor(I)V

    .line 4706
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setDrawingFillColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4708
    :cond_c
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {v2, p2}, Lcom/cerience/reader/app/RectSelector;->setColor(I)V

    .line 4709
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setDrawingColor(Landroid/content/Context;I)V

    goto :goto_1

    .line 4711
    :cond_d
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v2, v4, :cond_e

    .line 4712
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setHighlightColor(Landroid/content/Context;I)V

    goto/16 :goto_1

    .line 4713
    :cond_e
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v2, v3, :cond_f

    .line 4714
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setUnderlineColor(Landroid/content/Context;I)V

    goto/16 :goto_1

    .line 4715
    :cond_f
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v2, v5, :cond_0

    .line 4716
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p2}, Lcom/cerience/reader/app/Prefs;->setCrossOutColor(Landroid/content/Context;I)V

    goto/16 :goto_1
.end method

.method private showAuthorPrompt()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 3538
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/app/Prefs;->getAuthor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    .line 3539
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3540
    .local v1, "dlg":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 3541
    .local v2, "inflator":Landroid/view/LayoutInflater;
    const v4, 0x7f03000f

    invoke-virtual {v2, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 3542
    .local v3, "view":Landroid/view/View;
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 3543
    const v4, 0x7f070026

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 3544
    .local v0, "cb":Landroid/widget/CheckBox;
    new-instance v4, Lcom/cerience/reader/app/RenderView$10;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/RenderView$10;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v0, v4}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3553
    const v4, 0x7f0400ed

    new-instance v5, Lcom/cerience/reader/app/RenderView$11;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/RenderView$11;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v1, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3559
    const v4, 0x7f0400c8

    invoke-virtual {v1, v4, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3560
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3562
    .end local v0    # "cb":Landroid/widget/CheckBox;
    .end local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    .end local v2    # "inflator":Landroid/view/LayoutInflater;
    .end local v3    # "view":Landroid/view/View;
    :cond_0
    return-void
.end method

.method private updateAfterSaveAs(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "src"    # Ljava/lang/String;
    .param p2, "dst"    # Ljava/lang/String;

    .prologue
    .line 580
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Bookmarks;->remove(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V

    .line 583
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 584
    .local v0, "dstFile":Ljava/io/File;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v1, Lcom/cerience/reader/app/RenderState;->uri:Landroid/net/Uri;

    .line 585
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/FileItem;->setPath(Ljava/lang/String;)V

    .line 586
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    .line 587
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v1, Lcom/cerience/reader/app/RenderScreen;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/RenderScreen;->setTitle(Ljava/lang/CharSequence;)V

    .line 590
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v1, :cond_0

    .line 592
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 593
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 597
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    if-eqz v1, :cond_1

    .line 599
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pathName:Ljava/lang/String;

    .line 600
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Bookmarks;->add(Landroid/content/Context;Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;)V

    .line 604
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->saveRecent()V

    .line 605
    return-void

    .line 594
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V
    .locals 21
    .param p1, "curPos"    # Lcom/cerience/reader/render/XYPoint;
    .param p2, "scrolling"    # Z

    .prologue
    .line 2168
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v13

    .line 2169
    .local v13, "scrollRange":Lcom/cerience/reader/render/XYPoint;
    const/4 v11, 0x5

    .line 2170
    .local v11, "minPagePad":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v3

    .line 2171
    .local v3, "clientWidth":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v2

    .line 2172
    .local v2, "clientHeight":I
    const/4 v15, 0x0

    .line 2173
    .local v15, "xMin":I
    const/16 v17, 0x0

    .line 2174
    .local v17, "yMin":I
    const/16 v18, 0x0

    iget v0, v13, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    sub-int v19, v19, v3

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 2175
    .local v14, "xMax":I
    const/16 v18, 0x0

    iget v0, v13, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    sub-int v19, v19, v2

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 2177
    .local v16, "yMax":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v18

    if-eqz v18, :cond_8

    .line 2178
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/RenderContext;->getFirstReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v8

    .line 2179
    .local v8, "firstPos":Lcom/cerience/reader/render/XYPoint;
    if-eqz p2, :cond_4

    .line 2181
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/RenderContext;->getLastReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v10

    .line 2182
    .local v10, "lastPos":Lcom/cerience/reader/render/XYPoint;
    iget v15, v8, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2183
    iget v0, v8, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v17, v0

    .line 2184
    iget v14, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2185
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v16, v0

    .line 2265
    .end local v8    # "firstPos":Lcom/cerience/reader/render/XYPoint;
    .end local v10    # "lastPos":Lcom/cerience/reader/render/XYPoint;
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/app/ObjectSelector;->getSoftKeyboardSize()I

    move-result v9

    .line 2266
    .local v9, "keyboardSize":I
    if-lez v9, :cond_12

    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v18

    if-eqz v18, :cond_12

    .line 2267
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 2268
    .local v4, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-ge v0, v2, :cond_11

    .line 2270
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v18

    sub-int v18, v18, v2

    div-int/lit8 v17, v18, 0x2

    .line 2271
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v18

    sub-int v18, v18, v2

    div-int/lit8 v16, v18, 0x2

    .line 2277
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v18

    if-eqz v18, :cond_1

    if-eqz p1, :cond_1

    .line 2278
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    move/from16 v1, v17

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v17

    .line 2279
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    move/from16 v1, v16

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 2286
    .end local v4    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_1
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-ge v0, v15, :cond_13

    .line 2287
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iput v15, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2290
    :cond_2
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    move/from16 v1, v17

    if-ge v0, v1, :cond_14

    .line 2291
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move/from16 v0, v17

    move-object/from16 v1, v18

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2294
    :cond_3
    :goto_4
    return-void

    .line 2186
    .end local v9    # "keyboardSize":I
    .restart local v8    # "firstPos":Lcom/cerience/reader/render/XYPoint;
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v18

    if-eqz v18, :cond_6

    .line 2188
    iget v0, v8, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v16, v0

    move/from16 v17, v16

    .line 2189
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    .line 2190
    .local v12, "pos":Lcom/cerience/reader/render/XYPoint;
    :goto_5
    if-eqz v12, :cond_0

    .line 2191
    iget v0, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-gt v0, v1, :cond_5

    .line 2192
    iget v0, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v16, v0

    move/from16 v17, v16

    .line 2193
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    goto :goto_5

    .line 2197
    .end local v12    # "pos":Lcom/cerience/reader/render/XYPoint;
    :cond_6
    iget v14, v8, Lcom/cerience/reader/render/XYPoint;->x:I

    move v15, v14

    .line 2198
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    .line 2199
    .restart local v12    # "pos":Lcom/cerience/reader/render/XYPoint;
    :goto_6
    if-eqz v12, :cond_0

    .line 2200
    iget v0, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-gt v0, v1, :cond_7

    .line 2201
    iget v14, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    move v15, v14

    .line 2202
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    goto :goto_6

    .line 2205
    .end local v8    # "firstPos":Lcom/cerience/reader/render/XYPoint;
    .end local v12    # "pos":Lcom/cerience/reader/render/XYPoint;
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v18

    if-eqz v18, :cond_0

    .line 2206
    if-nez p2, :cond_f

    .line 2207
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 2208
    .restart local v4    # "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v18

    if-eqz v18, :cond_c

    .line 2210
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-gt v0, v3, :cond_a

    .line 2212
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v19, v3, v19

    div-int/lit8 v19, v19, 0x2

    sub-int v14, v18, v19

    move v15, v14

    .line 2220
    :cond_9
    :goto_7
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v19, v2, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v17, v18, v19

    .line 2221
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    .line 2222
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v19, v2, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2221
    add-int v18, v18, v19

    sub-int v16, v18, v2

    .line 2223
    goto/16 :goto_0

    .line 2213
    :cond_a
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    sub-int v18, v18, v11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_b

    .line 2215
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    sub-int v14, v18, v11

    move v15, v14

    .line 2216
    goto :goto_7

    :cond_b
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int v18, v18, v11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    add-int v19, v19, v3

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_9

    .line 2218
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int v18, v18, v11

    sub-int v14, v18, v3

    move v15, v14

    goto/16 :goto_7

    .line 2225
    :cond_c
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v19, v3, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v15, v18, v19

    .line 2226
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    add-int v18, v18, v19

    .line 2227
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v19, v3, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2226
    add-int v18, v18, v19

    sub-int v14, v18, v3

    .line 2228
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-gt v0, v2, :cond_d

    .line 2230
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v19, v2, v19

    div-int/lit8 v19, v19, 0x2

    sub-int v16, v18, v19

    move/from16 v17, v16

    .line 2231
    goto/16 :goto_0

    :cond_d
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    sub-int v18, v18, v11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-le v0, v1, :cond_e

    .line 2233
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    sub-int v16, v18, v11

    move/from16 v17, v16

    .line 2234
    goto/16 :goto_0

    :cond_e
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int v18, v18, v11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    add-int v19, v19, v2

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_0

    .line 2236
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    add-int v18, v18, v11

    sub-int v16, v18, v2

    move/from16 v17, v16

    .line 2239
    goto/16 :goto_0

    .line 2241
    .end local v4    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_f
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->scrollingToPage:Z

    move/from16 v18, v0

    if-nez v18, :cond_0

    .line 2242
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v19

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 2243
    .local v5, "devRectCur":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 2244
    .local v6, "devRectFirst":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v19

    invoke-virtual/range {v18 .. v19}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 2245
    .local v7, "devRectLast":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v18

    if-eqz v18, :cond_10

    .line 2246
    iget v0, v6, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v19, v3, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v15, v18, v19

    .line 2247
    const/16 v18, 0x0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int v19, v19, v20

    .line 2248
    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    sub-int v20, v3, v20

    div-int/lit8 v20, v20, 0x2

    move/from16 v0, v20

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v20

    add-int v19, v19, v20

    sub-int v19, v19, v3

    .line 2247
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 2249
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v19, v2, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v17, v18, v19

    .line 2250
    const/16 v18, 0x0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    add-int v19, v19, v20

    .line 2251
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    sub-int v20, v2, v20

    div-int/lit8 v20, v20, 0x2

    move/from16 v0, v20

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v20

    add-int v19, v19, v20

    sub-int v19, v19, v2

    .line 2250
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 2252
    goto/16 :goto_0

    .line 2253
    :cond_10
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v19, v3, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v15, v18, v19

    .line 2254
    const/16 v18, 0x0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int v19, v19, v20

    .line 2255
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    sub-int v20, v3, v20

    div-int/lit8 v20, v20, 0x2

    move/from16 v0, v20

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v20

    add-int v19, v19, v20

    sub-int v19, v19, v3

    .line 2254
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 2256
    iget v0, v6, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v19, v2, v19

    div-int/lit8 v19, v19, 0x2

    move/from16 v0, v19

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v19

    sub-int v17, v18, v19

    .line 2257
    const/16 v18, 0x0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    add-int v19, v19, v20

    .line 2258
    iget v0, v7, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    sub-int v20, v2, v20

    div-int/lit8 v20, v20, 0x2

    move/from16 v0, v20

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v20

    add-int v19, v19, v20

    sub-int v19, v19, v2

    .line 2257
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v16

    goto/16 :goto_0

    .line 2273
    .end local v5    # "devRectCur":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "devRectFirst":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "devRectLast":Lcom/cerience/reader/render/XYRect;
    .restart local v4    # "devRect":Lcom/cerience/reader/render/XYRect;
    .restart local v9    # "keyboardSize":I
    :cond_11
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v19

    sub-int v17, v18, v19

    .line 2274
    iget v0, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v19

    add-int v18, v18, v19

    add-int/lit8 v18, v18, 0x4

    sub-int v16, v18, v2

    goto/16 :goto_1

    .line 2281
    .end local v4    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_12
    if-nez v9, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v18

    if-eqz v18, :cond_1

    if-eqz p1, :cond_1

    .line 2283
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    move/from16 v1, v16

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    goto/16 :goto_2

    .line 2288
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    move/from16 v0, v18

    if-le v0, v14, :cond_2

    .line 2289
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iput v14, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_3

    .line 2292
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    move/from16 v1, v16

    if-le v0, v1, :cond_3

    .line 2293
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move/from16 v0, v16

    move-object/from16 v1, v18

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_4
.end method


# virtual methods
.method public activateAnnotation(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 2
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    const/4 v1, 0x0

    .line 340
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v0

    if-nez v0, :cond_0

    .line 341
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 342
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector;

    invoke-direct {v0, p0, p1, v1}, Lcom/cerience/reader/app/AnnotSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 343
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 344
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 346
    :cond_0
    return-void
.end method

.method public addAnnotation(ILjava/lang/String;)V
    .locals 7
    .param p1, "type"    # I
    .param p2, "subject"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x1

    .line 3459
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getCoordinates()Ljava/util/Vector;

    move-result-object v1

    .line 3460
    .local v1, "coords":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    if-eqz v1, :cond_0

    .line 3461
    if-ne p1, v5, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v0

    .line 3462
    .local v0, "contents":Ljava/lang/String;
    :goto_0
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/cerience/reader/app/RenderView;->createAnnotation(ILjava/lang/String;Ljava/lang/String;Ljava/util/Vector;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v3

    .line 3463
    .local v3, "newAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-ne p1, v5, :cond_0

    .line 3464
    new-instance v2, Lcom/cerience/reader/app/NoteDialog;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/cerience/reader/app/RenderView$9;

    invoke-direct {v6, p0, v3}, Lcom/cerience/reader/app/RenderView$9;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    invoke-direct {v2, v4, v0, v5, v6}, Lcom/cerience/reader/app/NoteDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;)V

    .line 3469
    .local v2, "dlg":Lcom/cerience/reader/app/NoteDialog;
    invoke-virtual {v2}, Lcom/cerience/reader/app/NoteDialog;->show()V

    .line 3472
    .end local v0    # "contents":Ljava/lang/String;
    .end local v2    # "dlg":Lcom/cerience/reader/app/NoteDialog;
    .end local v3    # "newAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_0
    return-void

    .line 3461
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v4}, Lcom/cerience/reader/app/ObjectSelector;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public autoSaveIfPreferredAndPossible()V
    .locals 4

    .prologue
    .line 454
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getAutoSave(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 457
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-nez v1, :cond_0

    .line 458
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 459
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 460
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 461
    .local v0, "file":Ljava/io/File;
    invoke-static {v0}, Lcom/cerience/reader/app/Device;->isReadOnly(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 464
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->saveModifiedAnnots(Ljava/lang/String;ZZ)V

    .line 466
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/SyncService;->syncFiles(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 473
    .end local v0    # "file":Ljava/io/File;
    :cond_0
    :goto_0
    return-void

    .line 467
    .restart local v0    # "file":Ljava/io/File;
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public backPressed()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 476
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v1}, Lcom/cerience/reader/app/TTSHelper;->cancel()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 489
    :cond_0
    :goto_0
    return v0

    .line 478
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    move-result v1

    if-nez v1, :cond_0

    .line 480
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->history:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->empty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 481
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->navigateBack()V

    goto :goto_0

    .line 485
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_3

    .line 486
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->closeDocWithSave(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 488
    :cond_3
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    goto :goto_0
.end method

.method public bringToFront()V
    .locals 3

    .prologue
    .line 2155
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 2156
    .local v0, "layout":Landroid/view/ViewGroup;
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->requestFocus()Z

    .line 2157
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 2158
    const v2, 0x7f07001b

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/RenderView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 2159
    .local v1, "view":Landroid/view/View;
    if-eqz v1, :cond_0

    .line 2160
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 2162
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 2163
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 2164
    return-void
.end method

.method public calcLinks()V
    .locals 3

    .prologue
    .line 3151
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->pageLinkified:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->pageLinkRected:Z

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 3152
    .local v0, "calc":Z
    :goto_0
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    if-nez v1, :cond_0

    .line 3154
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/RenderView$LinkRects;->setRects(Ljava/util/Vector;)V

    .line 3155
    new-instance v1, Lcom/cerience/reader/app/RenderView$8;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/RenderView$8;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    .line 3176
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 3178
    :cond_0
    return-void

    .line 3151
    .end local v0    # "calc":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public calcView(ZILcom/cerience/reader/render/XYPoint;I)V
    .locals 33
    .param p1, "readMode"    # Z
    .param p2, "level"    # I
    .param p3, "refPt"    # Lcom/cerience/reader/render/XYPoint;
    .param p4, "refPtType"    # I

    .prologue
    .line 717
    const/16 v22, 0x0

    .line 718
    .local v22, "readXRef":Ljava/lang/Integer;
    const/16 v23, 0x0

    .line 719
    .local v23, "readYRef":Ljava/lang/Integer;
    const/16 v31, 0x0

    .line 722
    .local v31, "zoomRefPcnt":Landroid/graphics/PointF;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v21, v0

    .line 723
    .local v21, "oldReadMode":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move/from16 v0, p1

    iput-boolean v0, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 724
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    xor-int v16, v21, v2

    .line 725
    .local v16, "changedZoom":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_8

    .line 726
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move/from16 v0, p2

    iput v0, v2, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    .line 735
    :goto_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 738
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_d

    if-eqz v21, :cond_d

    if-nez p3, :cond_d

    .line 740
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v18

    .line 741
    .local v18, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 742
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 743
    move-object/from16 v0, v18

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 768
    .end local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_0
    :goto_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/render/RenderContext;->setScreenSize(II)V

    .line 771
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_e

    .line 772
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v5

    .line 773
    .local v5, "width":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v6

    .line 774
    .local v6, "height":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isOverlayingScrollBars()Z

    move-result v2

    if-nez v2, :cond_2

    .line 775
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 776
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHorizontalScrollbarHeight()I

    move-result v2

    sub-int/2addr v6, v2

    .line 777
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 778
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getVerticalScrollbarWidth()I

    move-result v2

    sub-int/2addr v5, v2

    .line 780
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/render/RenderContext;->calcReflow(IIIIZ)V

    .line 784
    .end local v5    # "width":I
    .end local v6    # "height":I
    :goto_2
    if-eqz v16, :cond_3

    .line 785
    new-instance v19, Landroid/util/DisplayMetrics;

    invoke-direct/range {v19 .. v19}, Landroid/util/DisplayMetrics;-><init>()V

    .line 786
    .local v19, "dm":Landroid/util/DisplayMetrics;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 787
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v8, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v9, v2, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v10, v2, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    .line 788
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v11, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v12, v2, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    move-object/from16 v0, v19

    iget v13, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    move-object/from16 v0, v19

    iget v14, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 789
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v15, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 787
    invoke-virtual/range {v7 .. v15}, Lcom/cerience/reader/pdf/CpdfRender;->setPdfPageZoom(IIIIIIIZ)V

    .line 793
    .end local v19    # "dm":Landroid/util/DisplayMetrics;
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v27

    .line 794
    .local v27, "scrollRange":Lcom/cerience/reader/render/XYPoint;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v25

    .line 795
    .local v25, "screenHeight":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v26

    .line 796
    .local v26, "screenWidth":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, v27

    iget v2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v0, v26

    if-le v2, v0, :cond_f

    const/4 v2, 0x1

    :goto_3
    iput-boolean v2, v3, Lcom/cerience/reader/app/RenderState;->horzScroll:Z

    .line 797
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, v27

    iget v2, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v0, v25

    if-le v2, v0, :cond_10

    const/4 v2, 0x1

    :goto_4
    iput-boolean v2, v3, Lcom/cerience/reader/app/RenderState;->vertScroll:Z

    .line 798
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->horzScroll:Z

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->vertScroll:Z

    if-eq v2, v3, :cond_4

    .line 800
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->horzScroll:Z

    if-eqz v2, :cond_11

    move-object/from16 v0, v27

    iget v2, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getScrollbarWH()I

    move-result v3

    sub-int v3, v25, v3

    if-le v2, v3, :cond_11

    .line 801
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/cerience/reader/app/RenderState;->vertScroll:Z

    .line 807
    :cond_4
    :goto_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v18

    .line 808
    .restart local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    if-eqz p3, :cond_12

    const/4 v2, 0x2

    move/from16 v0, p4

    if-ne v0, v2, :cond_12

    .line 810
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p3

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 811
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p3

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 853
    :cond_5
    :goto_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->pageLinkRected:Z

    if-eqz v2, :cond_7

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v2, :cond_6

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v0, v21

    if-eq v0, v2, :cond_7

    .line 854
    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/cerience/reader/app/RenderState;->pageLinkRected:Z

    .line 856
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->calcLinks()V

    .line 859
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 860
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->updateScroll(Lcom/cerience/reader/render/XYPoint;)V

    .line 868
    .end local v16    # "changedZoom":Z
    .end local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v21    # "oldReadMode":Z
    .end local v25    # "screenHeight":I
    .end local v26    # "screenWidth":I
    .end local v27    # "scrollRange":Lcom/cerience/reader/render/XYPoint;
    :goto_7
    return-void

    .line 728
    .restart local v16    # "changedZoom":Z
    .restart local v21    # "oldReadMode":Z
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    move/from16 v0, p2

    if-eq v0, v2, :cond_9

    .line 729
    const/16 v16, 0x1

    .line 731
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move/from16 v0, p2

    iput v0, v2, Lcom/cerience/reader/app/RenderState;->zoomLevel:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 861
    .end local v16    # "changedZoom":Z
    .end local v21    # "oldReadMode":Z
    :catch_0
    move-exception v20

    .line 866
    .local v20, "e":Ljava/lang/Exception;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_7

    .line 745
    .end local v20    # "e":Ljava/lang/Exception;
    .restart local v16    # "changedZoom":Z
    .restart local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    .restart local v21    # "oldReadMode":Z
    :cond_a
    :try_start_1
    move-object/from16 v0, v18

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    .line 747
    goto/16 :goto_1

    .line 748
    :cond_b
    move-object/from16 v0, v18

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int v30, v2, v3

    .line 749
    .local v30, "yTop":I
    move-object/from16 v0, v18

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int v28, v2, v3

    .line 750
    .local v28, "yBottom":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v17

    .line 751
    .local v17, "clientHeight":I
    if-ltz v30, :cond_c

    move/from16 v0, v30

    move/from16 v1, v17

    if-ge v0, v1, :cond_c

    .line 753
    new-instance v24, Ljava/lang/Integer;

    move-object/from16 v0, v24

    move/from16 v1, v30

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .end local v23    # "readYRef":Ljava/lang/Integer;
    .local v24, "readYRef":Ljava/lang/Integer;
    move-object/from16 v23, v24

    .line 754
    .end local v24    # "readYRef":Ljava/lang/Integer;
    .restart local v23    # "readYRef":Ljava/lang/Integer;
    goto/16 :goto_1

    :cond_c
    if-ltz v28, :cond_0

    move/from16 v0, v28

    move/from16 v1, v17

    if-ge v0, v1, :cond_0

    .line 756
    new-instance v24, Ljava/lang/Integer;

    sub-int v2, v17, v28

    neg-int v2, v2

    move-object/from16 v0, v24

    invoke-direct {v0, v2}, Ljava/lang/Integer;-><init>(I)V

    .end local v23    # "readYRef":Ljava/lang/Integer;
    .restart local v24    # "readYRef":Ljava/lang/Integer;
    move-object/from16 v23, v24

    .line 759
    .end local v24    # "readYRef":Ljava/lang/Integer;
    .restart local v23    # "readYRef":Ljava/lang/Integer;
    goto/16 :goto_1

    .end local v17    # "clientHeight":I
    .end local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v28    # "yBottom":I
    .end local v30    # "yTop":I
    :cond_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v2, :cond_0

    if-nez v21, :cond_0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    if-eqz v2, :cond_0

    if-eqz p3, :cond_0

    .line 762
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v18

    .line 763
    .restart local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    new-instance v32, Landroid/graphics/PointF;

    move-object/from16 v0, p3

    iget v2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v2, v3

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 764
    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v3, v4

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 763
    move-object/from16 v0, v32

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .end local v31    # "zoomRefPcnt":Landroid/graphics/PointF;
    .local v32, "zoomRefPcnt":Landroid/graphics/PointF;
    move-object/from16 v31, v32

    .end local v32    # "zoomRefPcnt":Landroid/graphics/PointF;
    .restart local v31    # "zoomRefPcnt":Landroid/graphics/PointF;
    goto/16 :goto_1

    .line 782
    .end local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/render/RenderContext;->calcPage(II)V

    goto/16 :goto_2

    .line 796
    .restart local v25    # "screenHeight":I
    .restart local v26    # "screenWidth":I
    .restart local v27    # "scrollRange":Lcom/cerience/reader/render/XYPoint;
    :cond_f
    const/4 v2, 0x0

    goto/16 :goto_3

    .line 797
    :cond_10
    const/4 v2, 0x0

    goto/16 :goto_4

    .line 802
    :cond_11
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->vertScroll:Z

    if-eqz v2, :cond_4

    move-object/from16 v0, v27

    iget v2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getScrollbarWH()I

    move-result v3

    sub-int v3, v26, v3

    if-le v2, v3, :cond_4

    .line 803
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/cerience/reader/app/RenderState;->horzScroll:Z

    goto/16 :goto_5

    .line 812
    .restart local v18    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_17

    .line 813
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    invoke-virtual {v2}, Lcom/cerience/reader/blocker/Location;->getType()I

    move-result v2

    if-eqz v2, :cond_13

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    if-eqz v2, :cond_13

    .line 814
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->scrollToLocation()V

    goto/16 :goto_6

    .line 815
    :cond_13
    if-eqz v22, :cond_14

    .line 816
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_6

    .line 817
    :cond_14
    if-eqz v23, :cond_16

    .line 818
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v29

    .line 819
    .local v29, "yRef":I
    if-ltz v29, :cond_15

    .line 821
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v3, v3, v29

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_6

    .line 824
    :cond_15
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    sub-int v3, v3, v29

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_6

    .line 826
    .end local v29    # "yRef":I
    :cond_16
    if-nez v21, :cond_5

    .line 828
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 829
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_6

    .line 832
    :cond_17
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    invoke-virtual {v2}, Lcom/cerience/reader/blocker/Location;->getType()I

    move-result v2

    if-eqz v2, :cond_18

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    if-eqz v2, :cond_18

    .line 833
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->scrollToLocation()V

    goto/16 :goto_6

    .line 834
    :cond_18
    if-eqz v31, :cond_1a

    .line 836
    const/4 v2, 0x1

    move/from16 v0, p4

    if-ne v0, v2, :cond_19

    .line 837
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    move-object/from16 v0, v31

    iget v4, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 838
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v3, v3

    move-object/from16 v0, v31

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_6

    .line 839
    :cond_19
    const/4 v2, 0x3

    move/from16 v0, p4

    if-ne v0, v2, :cond_5

    .line 840
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    move-object/from16 v0, v31

    iget v4, v0, Landroid/graphics/PointF;->x:F

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    move-object/from16 v0, p3

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 841
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v3, v3

    move-object/from16 v0, v31

    iget v4, v0, Landroid/graphics/PointF;->y:F

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    move-object/from16 v0, p3

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_6

    .line 843
    :cond_1a
    if-eqz v21, :cond_5

    .line 845
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 846
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v18

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_6
.end method

.method public canSave(Z)Z
    .locals 3
    .param p1, "includeTempFiles"    # Z

    .prologue
    const/4 v1, 0x1

    .line 495
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v2, :cond_2

    .line 498
    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->uri:Landroid/net/Uri;

    if-eqz v2, :cond_1

    .line 506
    :cond_0
    :goto_0
    return v1

    .line 501
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v0

    .line 502
    .local v0, "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v2, :cond_2

    .line 503
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v2

    if-nez v2, :cond_0

    .line 506
    .end local v0    # "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    :cond_2
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public cancelSelection(Z)V
    .locals 3
    .param p1, "repaint"    # Z

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 3853
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eqz v0, :cond_0

    .line 3854
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 3855
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 3856
    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    .line 3857
    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    .line 3858
    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 3860
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 3861
    new-instance v0, Lcom/cerience/reader/app/ObjectSelector;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 3862
    if-eqz p1, :cond_1

    .line 3863
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 3865
    :cond_1
    return-void
.end method

.method public closeDoc(Z)V
    .locals 5
    .param p1, "exit"    # Z

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 937
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 939
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v1, v4}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 941
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->loadDocThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 942
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->docCancelled:Z

    .line 944
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->loadDocThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    .line 948
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    if-eqz v1, :cond_1

    .line 950
    :try_start_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->calcLinksThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    .line 955
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->saveRecent()V

    .line 957
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_6

    .line 959
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v1, :cond_2

    .line 960
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v1}, Lcom/cerience/reader/render/RenderContext;->stop()V

    .line 964
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_3

    .line 965
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->close()V

    .line 966
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-object v3, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 970
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v1, :cond_4

    .line 972
    :try_start_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 973
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 977
    :cond_4
    :goto_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    if-eqz v1, :cond_5

    .line 978
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    invoke-virtual {v1}, Lcom/cerience/reader/app/PDFHandler;->close()V

    .line 979
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-object v3, v1, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    .line 982
    :cond_5
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-boolean v4, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    .line 986
    :cond_6
    if-eqz p1, :cond_7

    .line 989
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->deleteAnnotRecoveryFile()V

    .line 991
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Device;->pruneTempFiles(Landroid/content/Context;)V

    .line 993
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    .line 994
    .local v0, "activity":Landroid/app/Activity;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setResult(I)V

    .line 995
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 997
    .end local v0    # "activity":Landroid/app/Activity;
    :cond_7
    return-void

    .line 974
    :catch_0
    move-exception v1

    goto :goto_2

    .line 952
    :catch_1
    move-exception v1

    goto :goto_1

    .line 951
    :catch_2
    move-exception v1

    goto :goto_1

    .line 946
    :catch_3
    move-exception v1

    goto :goto_0

    .line 945
    :catch_4
    move-exception v1

    goto :goto_0
.end method

.method public closeDocWithSave(Z)Z
    .locals 3
    .param p1, "exit"    # Z

    .prologue
    .line 872
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->autoSaveIfPreferredAndPossible()V

    .line 875
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 876
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 877
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 878
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v1, 0x7f040025

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 879
    const v1, 0x7f040124

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 880
    const v1, 0x7f0400ed

    new-instance v2, Lcom/cerience/reader/app/RenderView$4;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/RenderView$4;-><init>(Lcom/cerience/reader/app/RenderView;Z)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 921
    const v1, 0x7f0400c8

    new-instance v2, Lcom/cerience/reader/app/RenderView$5;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/RenderView$5;-><init>(Lcom/cerience/reader/app/RenderView;Z)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 926
    const v1, 0x7f0400b4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 927
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 929
    const/4 v1, 0x0

    .line 933
    .end local v0    # "dlg":Landroid/app/AlertDialog$Builder;
    :goto_0
    return v1

    .line 932
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    .line 933
    const/4 v1, 0x1

    goto :goto_0
.end method

.method protected computeHorizontalScrollExtent()I
    .locals 1

    .prologue
    .line 2958
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v0

    return v0
.end method

.method protected computeHorizontalScrollOffset()I
    .locals 1

    .prologue
    .line 2963
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    .line 2964
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2965
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected computeHorizontalScrollRange()I
    .locals 1

    .prologue
    .line 2970
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    .line 2971
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2972
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected computeVerticalScrollExtent()I
    .locals 1

    .prologue
    .line 2977
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v0

    return v0
.end method

.method protected computeVerticalScrollOffset()I
    .locals 1

    .prologue
    .line 2982
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    .line 2983
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2984
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected computeVerticalScrollRange()I
    .locals 1

    .prologue
    .line 2989
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v0, :cond_0

    .line 2990
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2991
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public copySelection()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 3881
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    .line 3882
    .local v1, "text":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 3883
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const-string v4, "clipboard"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    .line 3884
    .local v0, "clipboardManager":Landroid/text/ClipboardManager;
    if-eqz v0, :cond_0

    .line 3885
    invoke-virtual {v0, v1}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    .line 3888
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v4, 0x7f04012e

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    .line 3889
    .local v2, "toast":Landroid/widget/Toast;
    const/16 v3, 0x11

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    invoke-virtual {v2, v3, v5, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 3890
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 3893
    .end local v0    # "clipboardManager":Landroid/text/ClipboardManager;
    .end local v2    # "toast":Landroid/widget/Toast;
    :cond_0
    return-void
.end method

.method public doSave()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 510
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 512
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v2, Lcom/cerience/reader/app/RenderScreen;

    invoke-virtual {v2, v3, v3}, Lcom/cerience/reader/app/RenderScreen;->showSaveAs(ZZ)V

    .line 531
    :goto_0
    return-void

    .line 514
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 515
    .local v1, "file":Ljava/io/File;
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->isReadOnly(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 516
    invoke-virtual {p0, v1, v1}, Lcom/cerience/reader/app/RenderView;->doSaveAs(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    .line 519
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 520
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v2, 0x7f040025

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 521
    const v2, 0x7f04004b

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 522
    const v2, 0x7f0400cf

    new-instance v3, Lcom/cerience/reader/app/RenderView$3;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/RenderView$3;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 527
    const v2, 0x7f0400b4

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 528
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0
.end method

.method public doSaveAs(Ljava/io/File;Ljava/io/File;)V
    .locals 7
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dst"    # Ljava/io/File;

    .prologue
    const v6, 0x7f040045

    const/4 v5, 0x0

    .line 536
    invoke-virtual {p1, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 539
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-virtual {p0, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->saveModifiedAnnots(Ljava/lang/String;ZZ)V

    .line 542
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/SyncService;->syncFiles(Landroid/content/Context;)V

    .line 545
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v3, 0x7f040125

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    .line 546
    .local v1, "toast":Landroid/widget/Toast;
    const/16 v2, 0x11

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 547
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 576
    .end local v1    # "toast":Landroid/widget/Toast;
    :goto_0
    return-void

    .line 548
    :catch_0
    move-exception v0

    .line 549
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, v6, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 553
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->saveRecent()V

    .line 555
    invoke-static {p1, p2}, Lcom/cerience/reader/app/Device;->copy(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 557
    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-virtual {p0, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->saveModifiedAnnots(Ljava/lang/String;ZZ)V

    .line 559
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Prefs;->setCurrentDeviceDirectory(Landroid/content/Context;Ljava/lang/String;)V

    .line 560
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/RenderView;->updateAfterSaveAs(Ljava/lang/String;Ljava/lang/String;)V

    .line 562
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v3, 0x7f040125

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    .line 563
    .restart local v1    # "toast":Landroid/widget/Toast;
    const/16 v2, 0x11

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 564
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 565
    .end local v1    # "toast":Landroid/widget/Toast;
    :catch_1
    move-exception v0

    .line 566
    .restart local v0    # "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, v6, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 569
    :try_start_2
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    .line 570
    :catch_2
    move-exception v2

    goto :goto_0

    .line 573
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, v6, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method

.method public ensureVisible(Lcom/cerience/reader/blocker/PageRect;)V
    .locals 16
    .param p1, "pageRect"    # Lcom/cerience/reader/blocker/PageRect;

    .prologue
    .line 1067
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v11}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 1068
    if-eqz p1, :cond_2

    .line 1069
    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v11}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/render/XYRect;

    .line 1070
    .local v9, "userRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p1

    iget v11, v0, Lcom/cerience/reader/blocker/PageRect;->type:I

    const/4 v12, 0x1

    if-ne v11, v12, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v11

    if-nez v11, :cond_0

    .line 1074
    const/4 v6, 0x1

    .local v6, "i":I
    :goto_0
    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v11}, Ljava/util/Vector;->size()I

    move-result v11

    if-lt v6, v11, :cond_3

    .line 1078
    .end local v6    # "i":I
    :cond_0
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v11, v11, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v11, v9}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v10

    .line 1079
    .local v10, "visRect":Landroid/graphics/Rect;
    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v7, v11}, Lcom/cerience/reader/render/XYPoint;-><init>(Lcom/cerience/reader/render/XYPoint;)V

    .line 1081
    .local v7, "oldScroll":Lcom/cerience/reader/render/XYPoint;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 1082
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v13, v10, Landroid/graphics/Rect;->left:I

    add-int/2addr v12, v13

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1083
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v13, v10, Landroid/graphics/Rect;->top:I

    add-int/2addr v12, v13

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1084
    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 1085
    iget v11, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ne v11, v12, :cond_4

    iget v11, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ne v11, v12, :cond_4

    const/4 v8, 0x0

    .line 1127
    .local v8, "scrolled":Z
    :cond_1
    :goto_1
    if-nez v8, :cond_2

    .line 1129
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 1130
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v12, 0x0

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x1

    invoke-virtual {v11, v12, v13, v14, v15}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 1133
    .end local v7    # "oldScroll":Lcom/cerience/reader/render/XYPoint;
    .end local v8    # "scrolled":Z
    .end local v9    # "userRect":Lcom/cerience/reader/render/XYRect;
    .end local v10    # "visRect":Landroid/graphics/Rect;
    :cond_2
    return-void

    .line 1075
    .restart local v6    # "i":I
    .restart local v9    # "userRect":Lcom/cerience/reader/render/XYRect;
    :cond_3
    move-object/from16 v0, p1

    iget-object v11, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v11, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v9, v11}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 1074
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 1085
    .end local v6    # "i":I
    .restart local v7    # "oldScroll":Lcom/cerience/reader/render/XYPoint;
    .restart local v10    # "visRect":Landroid/graphics/Rect;
    :cond_4
    const/4 v8, 0x1

    goto :goto_1

    .line 1087
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v2

    .line 1088
    .local v2, "clientWidth":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v1

    .line 1092
    .local v1, "clientHeight":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getActionBarPopupWidth()I

    move-result v11

    sub-int v11, v2, v11

    div-int/lit8 v11, v11, 0x2

    invoke-virtual {v10}, Landroid/graphics/Rect;->centerX()I

    move-result v12

    sub-int v4, v11, v12

    .line 1093
    .local v4, "dx":I
    div-int/lit8 v11, v1, 0x2

    invoke-virtual {v10}, Landroid/graphics/Rect;->centerY()I

    move-result v12

    sub-int v5, v11, v12

    .line 1094
    .local v5, "dy":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v11

    if-eqz v11, :cond_6

    .line 1095
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v12, v12, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v11, v12}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 1096
    .local v3, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v11

    if-eqz v11, :cond_9

    .line 1098
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-gt v11, v2, :cond_7

    .line 1099
    const/4 v4, 0x0

    .line 1117
    .end local v3    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_6
    :goto_2
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v12, v4

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1118
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v12, v5

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1119
    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 1120
    iget v11, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ne v11, v12, :cond_c

    iget v11, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ne v11, v12, :cond_c

    const/4 v8, 0x0

    .line 1121
    .restart local v8    # "scrolled":Z
    :goto_3
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1122
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    iput v12, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1123
    if-eqz v8, :cond_1

    .line 1124
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    const/16 v12, 0x1f4

    invoke-virtual {v11, v4, v5, v12}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    goto/16 :goto_1

    .line 1100
    .end local v8    # "scrolled":Z
    .restart local v3    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_7
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v11, v4

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v11, v12

    if-lez v11, :cond_8

    .line 1101
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v11, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v4, v11, v12

    .line 1102
    goto :goto_2

    :cond_8
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v11, v12

    add-int/2addr v11, v4

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v11, v12

    if-ge v11, v2, :cond_6

    .line 1103
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v11, v12

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v11, v12

    sub-int v4, v2, v11

    .line 1105
    goto/16 :goto_2

    .line 1107
    :cond_9
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-gt v11, v1, :cond_a

    .line 1108
    const/4 v5, 0x0

    .line 1109
    goto/16 :goto_2

    :cond_a
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v11, v5

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v11, v12

    if-lez v11, :cond_b

    .line 1110
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v11, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v5, v11, v12

    .line 1111
    goto/16 :goto_2

    :cond_b
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v11, v12

    add-int/2addr v11, v5

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v11, v12

    if-ge v11, v1, :cond_6

    .line 1112
    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v11, v12

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v11, v12

    sub-int v5, v1, v11

    goto/16 :goto_2

    .line 1120
    .end local v3    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_c
    const/4 v8, 0x1

    goto/16 :goto_3
.end method

.method public finishActionMode()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 3715
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ActionBarHelper;->inActionMode()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 3716
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v3

    if-eqz v3, :cond_1

    :goto_0
    invoke-virtual {v2, v0}, Lcom/cerience/reader/app/ActionBarHelper;->finishActionMode(Z)V

    .line 3718
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3719
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->updateLayout(Z)V

    .line 3723
    :cond_0
    :goto_1
    return v1

    :cond_1
    move v0, v1

    .line 3716
    goto :goto_0

    :cond_2
    move v1, v0

    .line 3723
    goto :goto_1
.end method

.method public getActionBarHelper()Lcom/cerience/reader/app/ActionBarHelper;
    .locals 1

    .prologue
    .line 3727
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    return-object v0
.end method

.method public getBackgroundColor()I
    .locals 1

    .prologue
    .line 1136
    const v0, -0x777778

    return v0
.end method

.method public getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1140
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v3, 0x7f02006d

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1141
    .local v1, "bm":Landroid/graphics/Bitmap;
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 1142
    .local v0, "backDrawable":Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v3

    invoke-virtual {v0, v4, v4, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 1143
    return-object v0
.end method

.method getClientHeight()I
    .locals 2

    .prologue
    .line 1147
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v0

    .line 1148
    .local v0, "height":I
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayingScrollBars()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->horzScroll:Z

    if-eqz v1, :cond_0

    .line 1149
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHorizontalScrollbarHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1150
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ObjectSelector;->getSoftKeyboardSize()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1151
    return v0
.end method

.method getClientWidth()I
    .locals 2

    .prologue
    .line 1155
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v0

    .line 1156
    .local v0, "width":I
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayingScrollBars()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->vertScroll:Z

    if-eqz v1, :cond_0

    .line 1157
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getVerticalScrollbarWidth()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1158
    :cond_0
    return v0
.end method

.method public getNumPages()I
    .locals 1

    .prologue
    .line 1232
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderState;->getNumPages()I

    move-result v0

    return v0
.end method

.method public getOrientationZoomLevel()I
    .locals 1

    .prologue
    .line 1175
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcDefaultZoomLevel()I

    move-result v0

    return v0
.end method

.method public getOverlayBars()Lcom/cerience/reader/app/OverlayBars;
    .locals 1

    .prologue
    .line 3004
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    return-object v0
.end method

.method public getPageMsg()Ljava/lang/String;
    .locals 3

    .prologue
    .line 1236
    const/4 v0, -0x1

    .line 1237
    .local v0, "resID":I
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_0

    .line 1238
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->isPageBlank(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1239
    const v0, 0x7f0400ee

    .line 1245
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1

    .line 1240
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->isPageError(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1241
    const v0, 0x7f0400f0

    goto :goto_0

    .line 1242
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1243
    const v0, 0x7f0400f1

    goto :goto_0

    .line 1245
    :cond_3
    const/4 v1, 0x0

    goto :goto_1
.end method

.method public getPageNum()I
    .locals 1

    .prologue
    .line 1249
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    return v0
.end method

.method public getPagePoint(IFF)Landroid/graphics/Point;
    .locals 6
    .param p1, "pageNum"    # I
    .param p2, "x"    # F
    .param p3, "y"    # F

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1257
    const/4 v3, 0x2

    new-array v2, v3, [F

    aput p2, v2, v4

    aput p3, v2, v5

    .line 1258
    .local v2, "pts":[F
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v1

    .line 1259
    .local v1, "matrix":Landroid/graphics/Matrix;
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 1260
    .local v0, "inverse":Landroid/graphics/Matrix;
    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 1261
    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 1262
    new-instance v3, Landroid/graphics/Point;

    aget v4, v2, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aget v5, v2, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    return-object v3
.end method

.method getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;
    .locals 2
    .param p1, "pageNum"    # I
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 1253
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v0

    return-object v0
.end method

.method public getPageRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;
    .locals 4
    .param p1, "pageNum"    # I
    .param p2, "xyRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1266
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v1

    .line 1267
    .local v1, "matrix":Landroid/graphics/Matrix;
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 1268
    .local v0, "inverse":Landroid/graphics/Matrix;
    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 1269
    invoke-virtual {p2}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v3

    .line 1270
    .local v3, "rectF":Landroid/graphics/RectF;
    invoke-virtual {v0, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1271
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 1272
    .local v2, "rect":Landroid/graphics/Rect;
    invoke-virtual {v3, v2}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 1273
    return-object v2
.end method

.method public getRenderState()Lcom/cerience/reader/app/RenderState;
    .locals 1

    .prologue
    .line 662
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    return-object v0
.end method

.method public getScreenDPI()I
    .locals 3

    .prologue
    .line 1287
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1288
    .local v0, "dm":Landroid/util/DisplayMetrics;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 1289
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    return v1
.end method

.method public getScreenPoint(IFF)Landroid/graphics/Point;
    .locals 5
    .param p1, "pageNum"    # I
    .param p2, "x"    # F
    .param p3, "y"    # F

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1293
    const/4 v2, 0x2

    new-array v1, v2, [F

    aput p2, v1, v3

    aput p3, v1, v4

    .line 1294
    .local v1, "pts":[F
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v0

    .line 1295
    .local v0, "matrix":Landroid/graphics/Matrix;
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 1296
    new-instance v2, Landroid/graphics/Point;

    aget v3, v1, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aget v4, v1, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    return-object v2
.end method

.method public getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;
    .locals 3
    .param p1, "pageNum"    # I
    .param p2, "xyRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1300
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getMatrix(I)Landroid/graphics/Matrix;

    move-result-object v0

    .line 1301
    .local v0, "matrix":Landroid/graphics/Matrix;
    invoke-virtual {p2}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v2

    .line 1302
    .local v2, "rectF":Landroid/graphics/RectF;
    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1303
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1304
    .local v1, "rect":Landroid/graphics/Rect;
    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 1305
    return-object v1
.end method

.method public getScrollbarWH()I
    .locals 1

    .prologue
    .line 1309
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayingScrollBars()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1310
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getVerticalScrollbarWidth()I

    move-result v0

    .line 1311
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getSearchPopup()Lcom/cerience/reader/app/SearchPopup;
    .locals 1

    .prologue
    .line 3053
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    return-object v0
.end method

.method public getSearchRange()Lcom/cerience/reader/blocker/ObjRange;
    .locals 1

    .prologue
    .line 1315
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    return-object v0
.end method

.method public getSelectedText()Ljava/lang/String;
    .locals 6

    .prologue
    .line 4570
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v1, :cond_0

    .line 4571
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 4572
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    if-eqz v0, :cond_0

    .line 4573
    iget-object v1, v0, Lcom/cerience/reader/blocker/PageRect;->str:Ljava/lang/String;

    .line 4576
    .end local v0    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getToolbar()Lcom/cerience/reader/app/Toolbar;
    .locals 1

    .prologue
    .line 3094
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    return-object v0
.end method

.method getVisibleBottom()I
    .locals 2

    .prologue
    .line 1169
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1170
    .local v0, "r":Landroid/graphics/Rect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 1171
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    return v1
.end method

.method getVisibleTop()I
    .locals 2

    .prologue
    .line 1162
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1163
    .local v0, "r":Landroid/graphics/Rect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 1164
    iget v1, v0, Landroid/graphics/Rect;->top:I

    .line 1165
    .local v1, "top":I
    return v1
.end method

.method public gotoLocation(IILjava/lang/Object;IZ)V
    .locals 3
    .param p1, "destPageNum"    # I
    .param p2, "locType"    # I
    .param p3, "locObj"    # Ljava/lang/Object;
    .param p4, "locOpt"    # I
    .param p5, "saveHistory"    # Z

    .prologue
    const/4 v2, 0x0

    .line 1441
    if-eqz p5, :cond_0

    .line 1443
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->saveHistory()V

    .line 1449
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    invoke-virtual {v0, p2, p3, p4}, Lcom/cerience/reader/blocker/Location;->set(ILjava/lang/Object;I)V

    .line 1450
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v2, v1}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 1453
    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 1454
    return-void
.end method

.method public gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V
    .locals 15
    .param p1, "pageNum"    # I
    .param p2, "refPt"    # Lcom/cerience/reader/render/XYPoint;
    .param p3, "scrollToTopLeft"    # Z
    .param p4, "updateSiblingViews"    # Z

    .prologue
    .line 1357
    const/4 v12, 0x0

    .line 1358
    .local v12, "fitNewPage":Z
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getZoomLevel()I

    move-result v14

    .line 1359
    .local v14, "zoomLevel":I
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v0, p1

    if-eq v1, v0, :cond_1

    .line 1361
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 1364
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 1367
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    .line 1368
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    .line 1369
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->linkRects:Lcom/cerience/reader/app/RenderView$LinkRects;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/RenderView$LinkRects;->setRects(Ljava/util/Vector;)V

    .line 1372
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1373
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eqz v1, :cond_0

    .line 1375
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v1

    if-ne v14, v1, :cond_8

    .line 1376
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v1

    if-eq v14, v1, :cond_8

    .line 1375
    const/4 v12, 0x1

    .line 1381
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    .line 1382
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageFinished:Z

    .line 1383
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageOptimized:Z

    .line 1384
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageLinkified:Z

    .line 1385
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->pageLinkRected:Z

    .line 1386
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move/from16 v0, p1

    iput v0, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 1390
    :cond_1
    if-eqz p3, :cond_2

    .line 1391
    new-instance p2, Lcom/cerience/reader/render/XYPoint;

    .end local p2    # "refPt":Lcom/cerience/reader/render/XYPoint;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v1}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v1

    neg-int v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v2

    neg-int v2, v2

    move-object/from16 v0, p2

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 1394
    .restart local p2    # "refPt":Lcom/cerience/reader/render/XYPoint;
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    :goto_1
    const/4 v3, 0x2

    move-object/from16 v0, p2

    invoke-virtual {p0, v2, v1, v0, v3}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 1397
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    invoke-virtual {v1}, Lcom/cerience/reader/blocker/Location;->getType()I

    move-result v13

    .line 1398
    .local v13, "locType":I
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v1, :cond_a

    const/4 v1, 0x2

    if-eq v13, v1, :cond_a

    .line 1399
    const/4 v1, 0x4

    if-eq v13, v1, :cond_a

    const/4 v1, 0x5

    if-eq v13, v1, :cond_a

    .line 1398
    const/4 v10, 0x0

    .line 1402
    .local v10, "blockPage":Z
    :goto_2
    new-instance v11, Landroid/util/DisplayMetrics;

    invoke-direct {v11}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1403
    .local v11, "dm":Landroid/util/DisplayMetrics;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 1404
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v2, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v4, v2, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    .line 1405
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v5, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v6, v2, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    iget v7, v11, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v8, v11, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1406
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v9, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v2, p1

    .line 1404
    invoke-virtual/range {v1 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->loadPdfPage(IIIIIIIZZ)V

    .line 1409
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1410
    if-nez v12, :cond_3

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move/from16 v0, p1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v1

    if-ge v14, v1, :cond_4

    .line 1411
    :cond_3
    new-instance v1, Lcom/cerience/reader/app/RenderView$6;

    move/from16 v0, p1

    invoke-direct {v1, p0, v0}, Lcom/cerience/reader/app/RenderView$6;-><init>(Lcom/cerience/reader/app/RenderView;I)V

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 1420
    :cond_4
    if-eqz p4, :cond_5

    .line 1422
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    .line 1426
    :cond_5
    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->showedBars:Z

    if-nez v1, :cond_7

    .line 1427
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getShowToolbars(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1428
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 1435
    :cond_6
    :goto_3
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/cerience/reader/app/RenderView;->showedBars:Z

    .line 1437
    :cond_7
    return-void

    .line 1375
    .end local v10    # "blockPage":Z
    .end local v11    # "dm":Landroid/util/DisplayMetrics;
    .end local v13    # "locType":I
    :cond_8
    const/4 v12, 0x0

    goto/16 :goto_0

    .line 1394
    :cond_9
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto/16 :goto_1

    .line 1398
    .restart local v13    # "locType":I
    :cond_a
    const/4 v10, 0x1

    goto :goto_2

    .line 1429
    .restart local v10    # "blockPage":Z
    .restart local v11    # "dm":Landroid/util/DisplayMetrics;
    :cond_b
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "hidden"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1430
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getToolbarPinned(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1433
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    goto :goto_3
.end method

.method public gotoURI(Ljava/lang/String;)V
    .locals 5
    .param p1, "uri"    # Ljava/lang/String;

    .prologue
    .line 1458
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1459
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1463
    .end local v1    # "intent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 1460
    :catch_0
    move-exception v0

    .line 1461
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v3, 0x7f040035

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method

.method public initView(Landroid/net/Uri;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;IIZ)V
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p3, "docTitle"    # Ljava/lang/String;
    .param p4, "password"    # Ljava/lang/String;
    .param p5, "tempFile"    # Ljava/io/File;
    .param p6, "maxPagesToCache"    # I
    .param p7, "layout"    # I
    .param p8, "supportsEditing"    # Z

    .prologue
    .line 673
    new-instance v2, Lcom/cerience/reader/app/RenderState;

    move/from16 v0, p7

    move/from16 v1, p8

    invoke-direct {v2, v0, v1}, Lcom/cerience/reader/app/RenderState;-><init>(IZ)V

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    .line 674
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-object p1, v2, Lcom/cerience/reader/app/RenderState;->uri:Landroid/net/Uri;

    .line 675
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-object p2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 676
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput-object p3, v2, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    .line 677
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p4

    iput-object v0, v2, Lcom/cerience/reader/app/RenderState;->password:Ljava/lang/String;

    .line 678
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p5

    iput-object v0, v2, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    .line 680
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v2, Lcom/cerience/reader/app/RenderState;->docPending:Z

    .line 681
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    new-instance v4, Lcom/cerience/reader/app/PDFHandler;

    iget-object v11, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-direct {v4, p0, v11}, Lcom/cerience/reader/app/PDFHandler;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/RenderState;)V

    iput-object v4, v2, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    .line 684
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const-string v4, "activity"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/ActivityManager;

    .line 685
    .local v9, "am":Landroid/app/ActivityManager;
    invoke-virtual {v9}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result v10

    .line 688
    .local v10, "memoryClass":I
    const/16 v2, 0x30

    if-le v10, v2, :cond_0

    .line 689
    const/16 v10, 0x30

    .line 691
    :cond_0
    const/16 v2, 0x18

    if-lt v10, v2, :cond_2

    const/4 v7, 0x1

    .line 692
    .local v7, "bitmapCacheEnabled":Z
    :goto_0
    const v2, 0xf4240

    mul-int/2addr v2, v10

    div-int/lit8 v3, v2, 0x3

    .line 693
    .local v3, "pageCacheSize":I
    const v2, 0xf4240

    mul-int/2addr v2, v10

    div-int/lit8 v6, v2, 0x6

    .line 694
    .local v6, "pageBitmapSize":I
    const v5, 0x7a120

    .line 696
    .local v5, "previewBitmapSize":I
    new-instance v8, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v8}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    .line 697
    .local v8, "colorMode":Lcom/cerience/reader/render/ColorMode;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getBackColor(Landroid/content/Context;)I

    move-result v2

    iput v2, v8, Lcom/cerience/reader/render/ColorMode;->backColor:I

    .line 698
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getForeColor(Landroid/content/Context;)I

    move-result v2

    iput v2, v8, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    .line 699
    iget-object v11, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    new-instance v2, Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v4, p6

    .line 700
    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/CpdfRender;-><init>(IIIIZLcom/cerience/reader/render/ColorMode;)V

    .line 699
    iput-object v2, v11, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 701
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, p8

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->enableAnnotations(Z)V

    .line 702
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender;->enableLinks(Z)V

    .line 703
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 704
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/CpdfRender;->setThumbnailVisibility(Z)V

    .line 706
    :cond_1
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/cerience/reader/app/RenderView;->historyEnabled:Z

    .line 709
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    .line 710
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    .line 711
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    .line 712
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    .line 713
    return-void

    .line 691
    .end local v3    # "pageCacheSize":I
    .end local v5    # "previewBitmapSize":I
    .end local v6    # "pageBitmapSize":I
    .end local v7    # "bitmapCacheEnabled":Z
    .end local v8    # "colorMode":Lcom/cerience/reader/render/ColorMode;
    :cond_2
    const/4 v7, 0x0

    goto :goto_0
.end method

.method public invalidate()V
    .locals 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongCall"
        }
    .end annotation

    .prologue
    const-wide/16 v9, 0x10

    const/4 v8, 0x0

    .line 5623
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 5624
    .local v3, "now":J
    iget-wide v5, p0, Lcom/cerience/reader/app/RenderView;->lastInvalidateTime:J

    sub-long v1, v3, v5

    .line 5625
    .local v1, "diff":J
    cmp-long v5, v1, v9

    if-gez v5, :cond_1

    .line 5626
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->invalidateHandler:Landroid/os/Handler;

    invoke-virtual {v5, v8}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v5

    if-nez v5, :cond_0

    .line 5627
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->invalidateHandler:Landroid/os/Handler;

    sub-long v6, v9, v1

    invoke-virtual {v5, v8, v6, v7}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 5653
    :cond_0
    :goto_0
    return-void

    .line 5631
    :cond_1
    iput-wide v3, p0, Lcom/cerience/reader/app/RenderView;->lastInvalidateTime:J

    .line 5633
    iget-boolean v5, p0, Lcom/cerience/reader/app/RenderView;->surfaceValid:Z

    if-eqz v5, :cond_0

    .line 5634
    const/4 v0, 0x0

    .line 5636
    .local v0, "c":Landroid/graphics/Canvas;
    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v5}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    .line 5637
    if-eqz v0, :cond_2

    .line 5638
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    monitor-enter v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 5639
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->onDraw(Landroid/graphics/Canvas;)V

    .line 5638
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 5648
    :cond_2
    if-eqz v0, :cond_0

    .line 5649
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v5, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 5638
    :catchall_0
    move-exception v5

    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 5642
    :catch_0
    move-exception v5

    .line 5648
    if-eqz v0, :cond_0

    .line 5649
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v5, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 5644
    :catchall_1
    move-exception v5

    .line 5648
    if-eqz v0, :cond_3

    .line 5649
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->holder:Landroid/view/SurfaceHolder;

    invoke-interface {v6, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 5651
    :cond_3
    throw v5
.end method

.method public isActionBarVisible()Z
    .locals 1

    .prologue
    .line 3731
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper;->isActionBarVisible()Z

    move-result v0

    return v0
.end method

.method public isFlinging()Z
    .locals 1

    .prologue
    .line 3664
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v0

    return v0
.end method

.method isOverlayBarsVisible()Z
    .locals 1

    .prologue
    .line 3008
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    invoke-virtual {v0}, Lcom/cerience/reader/app/OverlayBars;->isShown()Z

    move-result v0

    return v0
.end method

.method public isReadingView()Z
    .locals 1

    .prologue
    .line 1466
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    return v0
.end method

.method public isTextSelected()Z
    .locals 2

    .prologue
    .line 4580
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadDoc(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 1498
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docCancelled:Z

    if-eqz v0, :cond_0

    .line 1553
    :goto_0
    return-void

    .line 1501
    :cond_0
    new-instance v0, Lcom/cerience/reader/app/RenderView$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/RenderView$7;-><init>(Lcom/cerience/reader/app/RenderView;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->loadDocThread:Ljava/lang/Thread;

    .line 1552
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->loadDocThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0
.end method

.method public onActionModeDone()V
    .locals 10

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 3736
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 3737
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    const v7, 0x7f0a0005

    invoke-virtual {v6, v7}, Lcom/cerience/reader/app/ActionBarHelper;->showActionBar(I)V

    .line 3740
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "hidden"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 3741
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/cerience/reader/app/Prefs;->getToolbarPinned(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 3742
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v6, v8}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 3746
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v6}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v6

    if-ne v6, v4, :cond_5

    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v6}, Lcom/cerience/reader/app/ObjectSelector;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_5

    .line 3747
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v4, Lcom/cerience/reader/app/FreehandTool;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FreehandTool;->getDrawingPaths()Ljava/util/Vector;

    move-result-object v1

    .line 3748
    .local v1, "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 3750
    const/16 v4, 0x12

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0400d5

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/cerience/reader/app/RenderView;->addAnnotation(ILjava/lang/String;)V

    .line 3751
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->showAuthorPrompt()V

    .line 3771
    .end local v1    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_3
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v4, v9}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v4

    if-nez v4, :cond_4

    .line 3772
    invoke-virtual {p0, v8}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 3773
    :cond_4
    return-void

    .line 3753
    :cond_5
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v6}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v6

    if-ne v6, v5, :cond_6

    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v6}, Lcom/cerience/reader/app/ObjectSelector;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_6

    .line 3754
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v0, Lcom/cerience/reader/app/AnnotSelector;

    .line 3755
    .local v0, "annotSelector":Lcom/cerience/reader/app/AnnotSelector;
    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector;->isNewAnnot()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v4

    if-nez v4, :cond_3

    .line 3756
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->showAuthorPrompt()V

    goto :goto_0

    .line 3758
    .end local v0    # "annotSelector":Lcom/cerience/reader/app/AnnotSelector;
    :cond_6
    iget v6, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-eqz v6, :cond_3

    .line 3759
    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/CpdfRender;->allowAnnotationEdits()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 3760
    iget v6, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v6, v8, :cond_7

    .line 3761
    .local v3, "type":I
    :goto_1
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    if-eqz v4, :cond_9

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    .line 3762
    .local v2, "text":Ljava/lang/String;
    :goto_2
    invoke-virtual {p0, v3, v2}, Lcom/cerience/reader/app/RenderView;->addAnnotation(ILjava/lang/String;)V

    .line 3763
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->showAuthorPrompt()V

    goto :goto_0

    .line 3760
    .end local v2    # "text":Ljava/lang/String;
    .end local v3    # "type":I
    :cond_7
    iget v6, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-ne v6, v3, :cond_8

    move v3, v4

    goto :goto_1

    :cond_8
    move v3, v5

    goto :goto_1

    .line 3761
    .restart local v3    # "type":I
    :cond_9
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 3765
    .end local v3    # "type":I
    :cond_a
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v5, 0x7f040127

    invoke-static {v4, v5, v9}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .param p1, "newConfig"    # Landroid/content/res/Configuration;
    .annotation build Landroid/annotation/TargetApi;
        value = 0x8
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 2315
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2318
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2319
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/BookmarksPopup;->updateLayout(Z)V

    .line 2321
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/CommentsPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2322
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/CommentsPopup;->updateLayout(Z)V

    .line 2324
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2325
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/SearchPopup;->updateLayout(Z)V

    .line 2327
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ViewPopup;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2328
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    const v2, 0x7f070082

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/ViewPopup;->updateLayout(Lcom/cerience/reader/app/ActionBarHelper;IZ)V

    .line 2330
    :cond_3
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 30
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 2334
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v18

    .line 2335
    .local v18, "screenWidth":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v16

    .line 2336
    .local v16, "screenHeight":I
    if-lez v18, :cond_0

    if-gtz v16, :cond_1

    .line 2474
    :cond_0
    :goto_0
    return-void

    .line 2340
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    if-eqz v24, :cond_19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    move/from16 v24, v0

    if-eqz v24, :cond_19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    if-eqz v24, :cond_19

    .line 2342
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/RenderContext;->getOrientation()I

    move-result v24

    if-eqz v24, :cond_b

    .line 2343
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/RenderContext;->getOrientation()I

    move-result v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v25

    move-object/from16 v0, v25

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    move/from16 v25, v0

    move/from16 v0, v24

    move/from16 v1, v25

    if-eq v0, v1, :cond_b

    .line 2342
    const/4 v13, 0x1

    .line 2344
    .local v13, "reoriented":Z
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v25

    move-object/from16 v0, v25

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->setOrientation(I)V

    .line 2345
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/RenderContext;->getScreenWidth()I

    move-result v11

    .line 2346
    .local v11, "oldScreenWidth":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/RenderContext;->getScreenHeight()I

    move-result v10

    .line 2347
    .local v10, "oldScreenHeight":I
    move/from16 v0, v18

    if-ne v0, v11, :cond_c

    move/from16 v0, v16

    if-ne v0, v10, :cond_c

    const/4 v14, 0x0

    .line 2348
    .local v14, "resized":Z
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    move/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/render/RenderContext;->getRotation()I

    move-result v25

    move/from16 v0, v24

    move/from16 v1, v25

    if-eq v0, v1, :cond_d

    const/4 v15, 0x1

    .line 2349
    .local v15, "rotated":Z
    :goto_3
    if-nez v13, :cond_2

    if-nez v14, :cond_2

    if-eqz v15, :cond_8

    .line 2351
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 2352
    .local v8, "oldDevRect":Lcom/cerience/reader/render/XYRect;
    new-instance v9, Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v24, v0

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v25, v0

    sub-int v24, v24, v25

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v25, v0

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v26, v0

    sub-int v25, v25, v26

    move/from16 v0, v24

    move/from16 v1, v25

    invoke-direct {v9, v0, v1}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 2353
    .local v9, "oldRefPt":Lcom/cerience/reader/render/XYPoint;
    const/16 v21, 0x0

    .line 2354
    .local v21, "wasFitPage":Z
    const/16 v23, 0x0

    .line 2355
    .local v23, "wasFitWidth":Z
    const/16 v20, 0x0

    .line 2356
    .local v20, "wasFitHeight":Z
    const/16 v22, 0x0

    .line 2357
    .local v22, "wasFitPortrait":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v5, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    .line 2358
    .local v5, "curZoomLevel":I
    if-eqz v14, :cond_3

    .line 2359
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isFitPageZoomLevel()Z

    move-result v21

    .line 2360
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isFitWidthZoomLevel()Z

    move-result v23

    .line 2361
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isFitHeightZoomLevel()Z

    move-result v20

    .line 2362
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isFitPortraitZoomLevel()Z

    move-result v22

    .line 2365
    :cond_3
    if-eqz v15, :cond_4

    .line 2366
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->setRotation(I)V

    .line 2368
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move/from16 v1, v18

    move/from16 v2, v16

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/RenderContext;->setScreenSize(II)V

    .line 2369
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->setBackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2371
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v24, v0

    if-eqz v24, :cond_e

    .line 2372
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    move/from16 v19, v0

    .line 2388
    .local v19, "viewLevel":I
    :cond_5
    :goto_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v24, v0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v24

    move/from16 v2, v19

    move-object/from16 v3, v25

    move/from16 v4, v26

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 2391
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    move/from16 v0, v24

    move/from16 v1, v25

    if-ne v0, v1, :cond_6

    if-eqz v20, :cond_15

    .line 2392
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 2393
    .local v6, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v25, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v26, v0

    div-int/lit8 v26, v26, 0x2

    add-int v25, v25, v26

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v26

    div-int/lit8 v26, v26, 0x2

    sub-int v25, v25, v26

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2394
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v26, v0

    div-int/lit8 v26, v26, 0x2

    add-int v25, v25, v26

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v26

    div-int/lit8 v26, v26, 0x2

    sub-int v25, v25, v26

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2406
    .end local v6    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_7
    :goto_5
    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move/from16 v2, v25

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 2410
    .end local v5    # "curZoomLevel":I
    .end local v8    # "oldDevRect":Lcom/cerience/reader/render/XYRect;
    .end local v9    # "oldRefPt":Lcom/cerience/reader/render/XYPoint;
    .end local v19    # "viewLevel":I
    .end local v20    # "wasFitHeight":Z
    .end local v21    # "wasFitPage":Z
    .end local v22    # "wasFitPortrait":Z
    .end local v23    # "wasFitWidth":Z
    :cond_8
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->doubleTapZooming:Z

    move/from16 v24, v0

    if-nez v24, :cond_17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v24

    if-nez v24, :cond_17

    .line 2411
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v24, v0

    if-nez v24, :cond_9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->pageFinished:Z

    move/from16 v24, v0

    if-nez v24, :cond_9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/pdf/CpdfRender;->isPageCached(I)Z

    move-result v24

    if-nez v24, :cond_9

    .line 2412
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v24

    if-nez v24, :cond_17

    .line 2410
    :cond_9
    const/4 v7, 0x1

    .line 2413
    .local v7, "drawObjects":Z
    :goto_6
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    move/from16 v24, v0

    if-eqz v24, :cond_a

    .line 2414
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v7, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 2416
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v25, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    move-object/from16 v2, v25

    move-object/from16 v3, v26

    invoke-virtual {v0, v1, v2, v3, v7}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 2420
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v24

    const/16 v25, 0x4

    move/from16 v0, v24

    move/from16 v1, v25

    if-ne v0, v1, :cond_18

    .line 2421
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ObjectSelector;->draw(Landroid/graphics/Canvas;)V

    .line 2422
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->drawPageAnnotations(Landroid/graphics/Canvas;)V

    .line 2428
    :goto_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ObjectSelector;->drawHandles(Landroid/graphics/Canvas;)V

    .line 2430
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawFormFieldHighlights(Landroid/graphics/Canvas;)V

    .line 2433
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawSearchResults(Landroid/graphics/Canvas;)V

    .line 2436
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawTTSHighlight(Landroid/graphics/Canvas;)V

    .line 2439
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    move/from16 v24, v0

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    move/from16 v25, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->drawLink(Landroid/graphics/Canvas;IZ)V

    .line 2442
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawSelection(Landroid/graphics/Canvas;)V

    .line 2445
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawSelectionCursor(Landroid/graphics/Canvas;)V

    .line 2448
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawMagnifier(Landroid/graphics/Canvas;)V

    .line 2451
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    move/from16 v24, v0

    if-eqz v24, :cond_0

    .line 2452
    invoke-direct/range {p0 .. p1}, Lcom/cerience/reader/app/RenderView;->drawPageTurn(Landroid/graphics/Canvas;)V

    goto/16 :goto_0

    .line 2342
    .end local v7    # "drawObjects":Z
    .end local v10    # "oldScreenHeight":I
    .end local v11    # "oldScreenWidth":I
    .end local v13    # "reoriented":Z
    .end local v14    # "resized":Z
    .end local v15    # "rotated":Z
    :cond_b
    const/4 v13, 0x0

    goto/16 :goto_1

    .line 2347
    .restart local v10    # "oldScreenHeight":I
    .restart local v11    # "oldScreenWidth":I
    .restart local v13    # "reoriented":Z
    :cond_c
    const/4 v14, 0x1

    goto/16 :goto_2

    .line 2348
    .restart local v14    # "resized":Z
    :cond_d
    const/4 v15, 0x0

    goto/16 :goto_3

    .line 2373
    .restart local v5    # "curZoomLevel":I
    .restart local v8    # "oldDevRect":Lcom/cerience/reader/render/XYRect;
    .restart local v9    # "oldRefPt":Lcom/cerience/reader/render/XYPoint;
    .restart local v15    # "rotated":Z
    .restart local v20    # "wasFitHeight":Z
    .restart local v21    # "wasFitPage":Z
    .restart local v22    # "wasFitPortrait":Z
    .restart local v23    # "wasFitWidth":Z
    :cond_e
    if-nez v13, :cond_f

    if-eqz v15, :cond_10

    .line 2374
    :cond_f
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getOrientationZoomLevel()I

    move-result v19

    .line 2375
    .restart local v19    # "viewLevel":I
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v24

    if-eqz v24, :cond_5

    .line 2376
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v24

    move/from16 v0, v19

    move/from16 v1, v24

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2378
    goto/16 :goto_4

    .end local v19    # "viewLevel":I
    :cond_10
    if-eqz v21, :cond_11

    .line 2379
    const/16 v19, 0x0

    .restart local v19    # "viewLevel":I
    goto/16 :goto_4

    .line 2380
    .end local v19    # "viewLevel":I
    :cond_11
    if-eqz v23, :cond_12

    .line 2381
    const/16 v19, 0x1

    .restart local v19    # "viewLevel":I
    goto/16 :goto_4

    .line 2382
    .end local v19    # "viewLevel":I
    :cond_12
    if-eqz v20, :cond_13

    .line 2383
    const/16 v19, 0x2

    .restart local v19    # "viewLevel":I
    goto/16 :goto_4

    .line 2384
    .end local v19    # "viewLevel":I
    :cond_13
    if-eqz v22, :cond_14

    .line 2385
    const/16 v19, 0x3

    .restart local v19    # "viewLevel":I
    goto/16 :goto_4

    .line 2386
    .end local v19    # "viewLevel":I
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v24

    move/from16 v0, v24

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v19

    .restart local v19    # "viewLevel":I
    goto/16 :goto_4

    .line 2395
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v24, v0

    if-eqz v24, :cond_7

    if-eqz v14, :cond_7

    .line 2397
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 2398
    .restart local v6    # "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v24

    if-eqz v24, :cond_16

    .line 2399
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v25, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v26, v0

    move/from16 v0, v26

    int-to-long v0, v0

    move-wide/from16 v26, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-long v0, v0

    move-wide/from16 v28, v0

    mul-long v26, v26, v28

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-long v0, v0

    move-wide/from16 v28, v0

    div-long v26, v26, v28

    move-wide/from16 v0, v26

    long-to-int v0, v0

    move/from16 v26, v0

    add-int v25, v25, v26

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2400
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_5

    .line 2402
    :cond_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2403
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v24, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v25, v0

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v26, v0

    move/from16 v0, v26

    int-to-long v0, v0

    move-wide/from16 v26, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-long v0, v0

    move-wide/from16 v28, v0

    mul-long v26, v26, v28

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-long v0, v0

    move-wide/from16 v28, v0

    div-long v26, v26, v28

    move-wide/from16 v0, v26

    long-to-int v0, v0

    move/from16 v26, v0

    add-int v25, v25, v26

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_5

    .line 2410
    .end local v5    # "curZoomLevel":I
    .end local v6    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v8    # "oldDevRect":Lcom/cerience/reader/render/XYRect;
    .end local v9    # "oldRefPt":Lcom/cerience/reader/render/XYPoint;
    .end local v19    # "viewLevel":I
    .end local v20    # "wasFitHeight":Z
    .end local v21    # "wasFitPage":Z
    .end local v22    # "wasFitPortrait":Z
    .end local v23    # "wasFitWidth":Z
    :cond_17
    const/4 v7, 0x0

    goto/16 :goto_6

    .line 2425
    .restart local v7    # "drawObjects":Z
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->drawPageAnnotations(Landroid/graphics/Canvas;)V

    .line 2426
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/ObjectSelector;->draw(Landroid/graphics/Canvas;)V

    goto/16 :goto_7

    .line 2456
    .end local v7    # "drawObjects":Z
    .end local v10    # "oldScreenHeight":I
    .end local v11    # "oldScreenWidth":I
    .end local v13    # "reoriented":Z
    .end local v14    # "resized":Z
    .end local v15    # "rotated":Z
    :cond_19
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    .line 2457
    .local v12, "paint":Landroid/graphics/Paint;
    const/high16 v24, -0x1000000

    move/from16 v0, v24

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 2458
    new-instance v17, Landroid/graphics/Rect;

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v3, v18

    move/from16 v4, v16

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2459
    .local v17, "screenRect":Landroid/graphics/Rect;
    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v12}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 2461
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    if-eqz v24, :cond_0

    .line 2462
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docPending:Z

    move/from16 v24, v0

    if-eqz v24, :cond_1b

    .line 2464
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderState;->docPending:Z

    .line 2465
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    move/from16 v24, v0

    if-eqz v24, :cond_1a

    .line 2466
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->ph:Lcom/cerience/reader/app/PDFHandler;

    move-object/from16 v24, v0

    const/16 v25, 0x3

    const/16 v26, 0x0

    invoke-virtual/range {v24 .. v26}, Lcom/cerience/reader/app/PDFHandler;->pdfUpdate(II)V

    goto/16 :goto_0

    .line 2467
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->password:Ljava/lang/String;

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->loadDoc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 2468
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docError:Z

    move/from16 v24, v0

    if-eqz v24, :cond_0

    .line 2470
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    move-object/from16 v24, v0

    const v25, 0x7f0400ef

    invoke-virtual/range {v24 .. v25}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    move-object/from16 v2, v24

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->drawMsg(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 6
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v5, 0x7

    const/4 v2, 0x6

    const/4 v4, 0x4

    const/4 v3, 0x0

    const/4 v0, 0x1

    .line 2478
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_3

    .line 2486
    const/16 v1, 0x70

    if-eq p1, v1, :cond_0

    const/16 v1, 0x72

    if-ne p1, v1, :cond_1

    .line 2564
    :cond_0
    :goto_0
    return v0

    .line 2490
    :cond_1
    const/16 v1, 0x18

    if-eq p1, v1, :cond_4

    const/16 v1, 0x19

    if-eq p1, v1, :cond_4

    .line 2491
    if-eq p1, v4, :cond_4

    .line 2492
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2519
    :cond_2
    sparse-switch p1, :sswitch_data_0

    .line 2564
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    .line 2494
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v1, v3}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v1

    if-nez v1, :cond_6

    const/16 v1, 0x18

    if-ne p1, v1, :cond_6

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getVolumeKeyNavigation(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2495
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 2496
    invoke-virtual {p0, v3, v0}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2497
    invoke-virtual {p0, v3, v3}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto :goto_0

    .line 2500
    :cond_5
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    if-le v1, v0, :cond_0

    .line 2501
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto :goto_0

    .line 2505
    :cond_6
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v1, v3}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x19

    if-ne p1, v1, :cond_2

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getVolumeKeyNavigation(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2506
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 2507
    invoke-virtual {p0, v0, v0}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2508
    invoke-virtual {p0, v0, v3}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto :goto_0

    .line 2511
    :cond_7
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 2512
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto/16 :goto_0

    .line 2522
    :sswitch_0
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v1, v2, :cond_8

    .line 2523
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v1, v5, :cond_9

    .line 2524
    :cond_8
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->clickSelectionCursor()V

    goto/16 :goto_0

    .line 2525
    :cond_9
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 2526
    iput-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    .line 2527
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 2531
    :sswitch_1
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v1, v2, :cond_a

    .line 2532
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v1, v5, :cond_b

    .line 2533
    :cond_a
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p0, v3, v1}, Lcom/cerience/reader/app/RenderView;->moveSelectionCursor(II)V

    goto/16 :goto_0

    .line 2534
    :cond_b
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/app/RenderView;->activateLinkOnNonTouchEvent(FF)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2535
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v3, v1, v4}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_0

    .line 2539
    :sswitch_2
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v1, v2, :cond_c

    .line 2540
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v1, v5, :cond_d

    .line 2541
    :cond_c
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    neg-int v1, v1

    invoke-direct {p0, v1, v3}, Lcom/cerience/reader/app/RenderView;->moveSelectionCursor(II)V

    goto/16 :goto_0

    .line 2542
    :cond_d
    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/app/RenderView;->activateLinkOnNonTouchEvent(FF)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2543
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v1, v3, v4}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_0

    .line 2547
    :sswitch_3
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v1, v2, :cond_e

    .line 2548
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v1, v5, :cond_f

    .line 2549
    :cond_e
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p0, v1, v3}, Lcom/cerience/reader/app/RenderView;->moveSelectionCursor(II)V

    goto/16 :goto_0

    .line 2550
    :cond_f
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/app/RenderView;->activateLinkOnNonTouchEvent(FF)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2551
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v1, v3, v4}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_0

    .line 2555
    :sswitch_4
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v1, v2, :cond_10

    .line 2556
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v1, v5, :cond_11

    .line 2557
    :cond_10
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    neg-int v1, v1

    invoke-direct {p0, v3, v1}, Lcom/cerience/reader/app/RenderView;->moveSelectionCursor(II)V

    goto/16 :goto_0

    .line 2558
    :cond_11
    const/4 v1, 0x0

    const/high16 v2, -0x40800000    # -1.0f

    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/app/RenderView;->activateLinkOnNonTouchEvent(FF)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2559
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v3, v1, v4}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_0

    .line 2519
    :sswitch_data_0
    .sparse-switch
        0x13 -> :sswitch_4
        0x14 -> :sswitch_1
        0x15 -> :sswitch_2
        0x16 -> :sswitch_3
        0x17 -> :sswitch_0
        0x42 -> :sswitch_0
    .end sparse-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    .line 2569
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v1, :cond_4

    .line 2570
    const/16 v1, 0x18

    if-eq p1, v1, :cond_0

    const/16 v1, 0x19

    if-ne p1, v1, :cond_2

    .line 2571
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getVolumeKeyNavigation(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2596
    :cond_1
    :goto_0
    return v0

    .line 2573
    :cond_2
    iget v1, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5

    .line 2574
    const/16 v0, 0x42

    if-eq p1, v0, :cond_3

    .line 2575
    const/16 v0, 0x17

    if-ne p1, v0, :cond_4

    .line 2576
    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->activeLinkPressed:Z

    .line 2577
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2578
    iget v0, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/RenderView;->goToLink(I)V

    .line 2596
    :cond_4
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    .line 2580
    :cond_5
    const/16 v1, 0x70

    if-eq p1, v1, :cond_1

    const/16 v1, 0x72

    if-ne p1, v1, :cond_4

    goto :goto_0
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 1

    .prologue
    .line 2601
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->saveRecent()V

    .line 2602
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->autoSaveIfPreferredAndPossible()V

    .line 2603
    invoke-super {p0}, Landroid/view/SurfaceView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 28
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 2608
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v3, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v3, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-nez v3, :cond_1

    .line 2609
    :cond_0
    const/4 v3, 0x0

    .line 2915
    :goto_0
    return v3

    .line 2611
    :cond_1
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-eqz v3, :cond_2

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnTouch:Z

    if-nez v3, :cond_2

    .line 2612
    const/4 v3, 0x1

    goto :goto_0

    .line 2614
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2615
    const/4 v3, 0x1

    goto :goto_0

    .line 2617
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v0, v3

    move/from16 v26, v0

    .line 2618
    .local v26, "x":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v0, v3

    move/from16 v27, v0

    .line 2621
    .local v27, "y":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    move/from16 v0, v26

    move/from16 v1, v27

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 2623
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_6

    .line 2624
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 2625
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->initialTouchDownScrollPos:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->x:I

    iput v5, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2626
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->initialTouchDownScrollPos:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    iput v5, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2630
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v3}, Lcom/cerience/reader/render/RenderContext;->getLayout()I

    move-result v3

    and-int/lit8 v3, v3, 0x1

    const/4 v5, 0x1

    if-ne v3, v5, :cond_4

    .line 2631
    new-instance v24, Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v24

    move/from16 v1, v26

    move/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 2632
    .local v24, "screenPt":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, v24

    invoke-virtual {v3, v0}, Lcom/cerience/reader/render/RenderContext;->getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I

    move-result v18

    .line 2633
    .local v18, "pageNum":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v0, v18

    if-eq v0, v3, :cond_4

    .line 2634
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-virtual {v0, v1, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 2647
    .end local v18    # "pageNum":I
    .end local v24    # "screenPt":Lcom/cerience/reader/render/XYPoint;
    :cond_4
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->longPressActive:Z

    if-eqz v3, :cond_8

    .line 2648
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_5

    .line 2649
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->longPressActive:Z

    .line 2651
    :cond_5
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2637
    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_4

    # A quick Reflow tap must behave like a blank-area tap. The delayed
    # native text selector is queued from onShowPress(); cancel it on release
    # before it can select a word. A real long-press has already fired and is
    # still handled by GestureDetector.onLongPress / TableReflowViewer.
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_reflow_tap_cancel_done

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->longPressHandler:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeMessages(I)V

    :cond_reflow_tap_cancel_done
    .line 2640
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v3}, Lcom/cerience/reader/render/RenderContext;->getLayout()I

    move-result v3

    and-int/lit8 v3, v3, 0x1

    const/4 v5, 0x1

    if-eq v3, v5, :cond_7

    const/4 v3, 0x1

    :goto_2
    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 2641
    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    .line 2642
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->updateActionBar()V

    goto :goto_1

    .line 2640
    :cond_7
    const/4 v3, 0x0

    goto :goto_2

    .line 2654
    :cond_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Lcom/cerience/reader/app/ObjectSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 2655
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2657
    :cond_9
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ObjectSelector;->isCancelled()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 2658
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 2661
    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_c

    .line 2662
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x6

    if-eq v3, v5, :cond_b

    .line 2663
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x7

    if-ne v3, v5, :cond_e

    .line 2665
    :cond_b
    const/4 v3, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2666
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 2667
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2738
    :cond_c
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_18

    .line 2740
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_16

    .line 2741
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v4

    .line 2742
    .local v4, "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v5, v5, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v6, v6, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4, v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->getImageBlockObjFromPoint(Landroid/graphics/Point;ZI)Lcom/cerience/reader/blocker/BlockObj;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    .line 2743
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    if-eqz v3, :cond_d

    .line 2744
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2758
    .end local v4    # "pagePt":Landroid/graphics/Point;
    :cond_d
    :goto_3
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2668
    :cond_e
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_c

    .line 2669
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->supportsResizableSelections:Z

    if-eqz v3, :cond_c

    .line 2670
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v8, v8, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v5, v6, v7, v8}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v19

    .line 2671
    .local v19, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-lez v3, :cond_c

    .line 2673
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v5, 0x7f02007c

    invoke-static {v3, v5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 2674
    .local v11, "bitmap":Landroid/graphics/Bitmap;
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Lcom/cerience/reader/render/XYRect;

    .line 2675
    .local v22, "rect0":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_f

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_f

    const/4 v15, 0x0

    .line 2676
    .local v15, "horz0":Z
    :goto_4
    if-eqz v15, :cond_10

    .line 2678
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v5, v5

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v22

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v20

    .line 2679
    .local v20, "pt":Landroid/graphics/Point;
    new-instance v13, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v20

    iget v3, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v3, v5

    move-object/from16 v0, v20

    iget v5, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v13, v3, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 2685
    .local v13, "hitRect0":Lcom/cerience/reader/render/XYRect;
    :goto_5
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lcom/cerience/reader/render/XYRect;

    .line 2686
    .local v23, "rect1":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_11

    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/blocker/PageRect;->wModes:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_11

    const/16 v16, 0x0

    .line 2687
    .local v16, "horz1":Z
    :goto_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v23

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v20

    .line 2688
    if-eqz v16, :cond_12

    .line 2690
    new-instance v14, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v20

    iget v3, v0, Landroid/graphics/Point;->x:I

    move-object/from16 v0, v20

    iget v5, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v14, v3, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 2695
    .local v14, "hitRect1":Lcom/cerience/reader/render/XYRect;
    :goto_7
    move/from16 v0, v26

    move/from16 v1, v27

    invoke-virtual {v13, v0, v1}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 2697
    if-eqz v15, :cond_13

    .line 2698
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2699
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2700
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2701
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2708
    :goto_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v24

    .line 2709
    .local v24, "screenPt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v0, v24

    iget v5, v0, Landroid/graphics/Point;->x:I

    sub-int v5, v5, v26

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2710
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v0, v24

    iget v5, v0, Landroid/graphics/Point;->y:I

    sub-int v5, v5, v27

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2711
    const/4 v3, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2712
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2675
    .end local v13    # "hitRect0":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "hitRect1":Lcom/cerience/reader/render/XYRect;
    .end local v15    # "horz0":Z
    .end local v16    # "horz1":Z
    .end local v20    # "pt":Landroid/graphics/Point;
    .end local v23    # "rect1":Lcom/cerience/reader/render/XYRect;
    .end local v24    # "screenPt":Landroid/graphics/Point;
    :cond_f
    const/4 v15, 0x1

    goto/16 :goto_4

    .line 2682
    .restart local v15    # "horz0":Z
    :cond_10
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v20

    .line 2683
    .restart local v20    # "pt":Landroid/graphics/Point;
    new-instance v13, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v20

    iget v3, v0, Landroid/graphics/Point;->x:I

    move-object/from16 v0, v20

    iget v5, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-direct {v13, v3, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .restart local v13    # "hitRect0":Lcom/cerience/reader/render/XYRect;
    goto/16 :goto_5

    .line 2686
    .restart local v23    # "rect1":Lcom/cerience/reader/render/XYRect;
    :cond_11
    const/16 v16, 0x1

    goto/16 :goto_6

    .line 2693
    .restart local v16    # "horz1":Z
    :cond_12
    new-instance v14, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v20

    iget v3, v0, Landroid/graphics/Point;->x:I

    move-object/from16 v0, v20

    iget v5, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-direct {v14, v3, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .restart local v14    # "hitRect1":Lcom/cerience/reader/render/XYRect;
    goto/16 :goto_7

    .line 2703
    :cond_13
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2704
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2705
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2706
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v5, v3, Landroid/graphics/Point;->y:I

    goto/16 :goto_8

    .line 2713
    :cond_14
    move/from16 v0, v26

    move/from16 v1, v27

    invoke-virtual {v14, v0, v1}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2715
    if-eqz v16, :cond_15

    .line 2716
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2717
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2718
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2719
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2726
    :goto_9
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v24

    .line 2727
    .restart local v24    # "screenPt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v0, v24

    iget v5, v0, Landroid/graphics/Point;->x:I

    sub-int v5, v5, v26

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2728
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    move-object/from16 v0, v24

    iget v5, v0, Landroid/graphics/Point;->y:I

    sub-int v5, v5, v27

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2729
    const/4 v3, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2730
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2721
    .end local v24    # "screenPt":Landroid/graphics/Point;
    :cond_15
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v22

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2722
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, v22

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2723
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2724
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    move-object/from16 v0, v23

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v23

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    iput v5, v3, Landroid/graphics/Point;->y:I

    goto :goto_9

    .line 2745
    .end local v11    # "bitmap":Landroid/graphics/Bitmap;
    .end local v13    # "hitRect0":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "hitRect1":Lcom/cerience/reader/render/XYRect;
    .end local v15    # "horz0":Z
    .end local v16    # "horz1":Z
    .end local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v20    # "pt":Landroid/graphics/Point;
    .end local v22    # "rect0":Lcom/cerience/reader/render/XYRect;
    .end local v23    # "rect1":Lcom/cerience/reader/render/XYRect;
    :cond_16
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_17

    .line 2746
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    if-eqz v3, :cond_d

    .line 2747
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v4

    .line 2748
    .restart local v4    # "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v6, v6, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v5, v4, v6, v7}, Lcom/cerience/reader/pdf/CpdfRender;->getImageBlockObjFromPoint(Landroid/graphics/Point;ZI)Lcom/cerience/reader/blocker/BlockObj;

    move-result-object v5

    if-eq v3, v5, :cond_d

    .line 2749
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    .line 2750
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_3

    .line 2753
    .end local v4    # "pagePt":Landroid/graphics/Point;
    :cond_17
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_d

    .line 2754
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2755
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2756
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    goto/16 :goto_3

    .line 2759
    :cond_18
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x4

    if-ne v3, v5, :cond_1d

    .line 2761
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_1a

    .line 2762
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v4

    .line 2763
    .restart local v4    # "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v6, v4, Landroid/graphics/Point;->x:I

    iput v6, v5, Landroid/graphics/Point;->x:I

    iput v6, v3, Landroid/graphics/Point;->x:I

    .line 2764
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v6, v4, Landroid/graphics/Point;->y:I

    iput v6, v5, Landroid/graphics/Point;->y:I

    iput v6, v3, Landroid/graphics/Point;->y:I

    .line 2781
    .end local v4    # "pagePt":Landroid/graphics/Point;
    :cond_19
    :goto_a
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2765
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_1b

    .line 2766
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    add-int v5, v5, v26

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    add-int v6, v6, v27

    int-to-float v6, v6

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v5, v6}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v4

    .line 2767
    .restart local v4    # "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v5, v4, Landroid/graphics/Point;->x:I

    iput v5, v3, Landroid/graphics/Point;->x:I

    .line 2768
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    iget v5, v4, Landroid/graphics/Point;->y:I

    iput v5, v3, Landroid/graphics/Point;->y:I

    .line 2769
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/RenderView;->selectionPt0:Landroid/graphics/Point;

    .end local v4    # "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->selectionPt1:Landroid/graphics/Point;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v7, Lcom/cerience/reader/app/RenderState;->readMode:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual/range {v3 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 2770
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_a

    .line 2771
    :cond_1b
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_19

    .line 2772
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v3, :cond_1c

    .line 2773
    const/4 v3, 0x2

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2774
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2775
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    goto :goto_a

    .line 2777
    :cond_1c
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2778
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    goto/16 :goto_a

    .line 2782
    :cond_1d
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    const/4 v5, 0x5

    if-ne v3, v5, :cond_21

    .line 2783
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_1f

    .line 2785
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v3, v1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v4

    .line 2786
    .restart local v4    # "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v7, v5, Lcom/cerience/reader/app/RenderState;->readMode:Z

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object v5, v4

    invoke-virtual/range {v3 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 2787
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2798
    .end local v4    # "pagePt":Landroid/graphics/Point;
    :cond_1e
    :goto_b
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2788
    :cond_1f
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1e

    .line 2789
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v3, :cond_20

    .line 2790
    const/4 v3, 0x2

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2791
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2792
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    goto :goto_b

    .line 2794
    :cond_20
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 2795
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    goto :goto_b

    .line 2802
    :cond_21
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnTouch:Z

    if-eqz v3, :cond_2e

    .line 2803
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_26

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/cerience/reader/app/RenderView;->isPageTurnAnimated(I)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 2804
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-nez v3, :cond_26

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-nez v3, :cond_26

    .line 2806
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v12

    .line 2807
    .local v12, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    neg-int v3, v3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    neg-int v5, v5

    invoke-virtual {v12, v3, v5}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 2811
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_28

    .line 2812
    new-instance v21, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v3

    add-int/lit8 v3, v3, -0x32

    int-to-float v3, v3

    const/4 v5, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v7

    int-to-float v7, v7

    move-object/from16 v0, v21

    invoke-direct {v0, v3, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2817
    .local v21, "rect":Landroid/graphics/RectF;
    :goto_c
    move/from16 v0, v26

    int-to-float v3, v0

    move/from16 v0, v27

    int-to-float v5, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v3, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 2821
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_29

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v3

    if-eqz v3, :cond_29

    .line 2823
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 2824
    new-instance v3, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v3, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 2825
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v5

    iput-object v5, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 2837
    :cond_22
    :goto_d
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-eqz v3, :cond_23

    .line 2838
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, v3, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnBackBitmap:Landroid/graphics/Bitmap;

    .line 2839
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, v3, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v5, v5, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    .line 2843
    :cond_23
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-nez v3, :cond_25

    .line 2845
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_2b

    .line 2846
    new-instance v21, Landroid/graphics/RectF;

    .end local v21    # "rect":Landroid/graphics/RectF;
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x42480000    # 50.0f

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v7

    int-to-float v7, v7

    move-object/from16 v0, v21

    invoke-direct {v0, v3, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2851
    .restart local v21    # "rect":Landroid/graphics/RectF;
    :goto_e
    move/from16 v0, v26

    int-to-float v3, v0

    move/from16 v0, v27

    int-to-float v5, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v3, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 2855
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_2c

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v3

    if-eqz v3, :cond_2c

    .line 2857
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 2858
    new-instance v3, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v3, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 2859
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/render/RenderContext;->getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v5

    iput-object v5, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 2871
    :cond_24
    :goto_f
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-eqz v3, :cond_25

    .line 2872
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, v3, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v5, v5, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnBackBitmap:Landroid/graphics/Bitmap;

    .line 2873
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, v3, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeBitmap:Landroid/graphics/Bitmap;

    .line 2877
    :cond_25
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-eqz v3, :cond_26

    .line 2878
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnStartPt:Landroid/graphics/Point;

    move/from16 v0, v26

    move/from16 v1, v27

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 2879
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 2882
    .end local v12    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v21    # "rect":Landroid/graphics/RectF;
    :cond_26
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    if-eqz v3, :cond_2e

    .line 2883
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnCurPt:Landroid/graphics/Point;

    move/from16 v0, v26

    move/from16 v1, v27

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 2884
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_27

    .line 2885
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 2886
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    .line 2888
    :cond_27
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2889
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2814
    .restart local v12    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_28
    new-instance v21, Landroid/graphics/RectF;

    iget v3, v12, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v12, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v5

    add-int/lit8 v3, v3, -0x32

    int-to-float v3, v3

    iget v5, v12, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v5, v5

    .line 2815
    iget v6, v12, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v12, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    iget v7, v12, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v12, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    int-to-float v7, v7

    .line 2814
    move-object/from16 v0, v21

    invoke-direct {v0, v3, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .restart local v21    # "rect":Landroid/graphics/RectF;
    goto/16 :goto_c

    .line 2826
    :cond_29
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v5

    if-ge v3, v5, :cond_22

    .line 2828
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 2829
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_2a

    .line 2830
    new-instance v3, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v3, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 2834
    :goto_10
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v12

    .line 2835
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v12, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v6

    iget v7, v12, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_d

    .line 2832
    :cond_2a
    invoke-virtual {v12}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    goto :goto_10

    .line 2848
    :cond_2b
    new-instance v21, Landroid/graphics/RectF;

    .end local v21    # "rect":Landroid/graphics/RectF;
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    iget v5, v12, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v5, v5

    .line 2849
    iget v6, v12, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/lit8 v6, v6, 0x32

    int-to-float v6, v6

    iget v7, v12, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v12, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    int-to-float v7, v7

    .line 2848
    move-object/from16 v0, v21

    invoke-direct {v0, v3, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .restart local v21    # "rect":Landroid/graphics/RectF;
    goto/16 :goto_e

    .line 2860
    :cond_2c
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v5, 0x1

    if-le v3, v5, :cond_24

    .line 2862
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnActive:Z

    .line 2863
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_2d

    .line 2864
    new-instance v3, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-direct {v3, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    .line 2868
    :goto_11
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v12

    .line 2869
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v12, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v6

    iget v7, v12, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_f

    .line 2866
    :cond_2d
    invoke-virtual {v12}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/app/RenderView;->pageTurnForeRect:Landroid/graphics/RectF;

    goto :goto_11

    .line 2893
    .end local v12    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v21    # "rect":Landroid/graphics/RectF;
    :cond_2e
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2896
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v3}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v3

    if-nez v3, :cond_2f

    .line 2897
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->gestureDetector:Landroid/view/GestureDetector;

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2900
    :cond_2f
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_30

    .line 2903
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 2904
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v3

    if-nez v3, :cond_30

    .line 2905
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v17

    .line 2906
    .local v17, "mostVisisblePage":I
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/app/RenderView;->animatePageSnapBack:Z

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    move-result v25

    .line 2907
    .local v25, "scrolled":Z
    if-nez v25, :cond_30

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v0, v17

    if-eq v3, v0, :cond_30

    .line 2908
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    .line 2915
    .end local v17    # "mostVisisblePage":I
    .end local v25    # "scrolled":Z
    :cond_30
    :goto_12
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 2912
    :cond_31
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    goto :goto_12
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v7, 0x7

    const/4 v6, 0x6

    const/4 v3, 0x1

    .line 2920
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2950
    :cond_0
    :goto_0
    return v3

    .line 2923
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v4, :cond_7

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v4, :cond_7

    .line 2925
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v4}, Lcom/cerience/reader/app/ObjectSelector;->isEditing()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2926
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    goto :goto_0

    .line 2928
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getXPrecision()F

    move-result v5

    mul-float/2addr v4, v5

    float-to-int v0, v4

    .line 2929
    .local v0, "deltaX":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getYPrecision()F

    move-result v5

    mul-float/2addr v4, v5

    float-to-int v1, v4

    .line 2930
    .local v1, "deltaY":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 2931
    iget v4, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v4, v6, :cond_3

    .line 2932
    iget v4, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v4, v7, :cond_4

    .line 2933
    :cond_3
    invoke-direct {p0, v0, v1}, Lcom/cerience/reader/app/RenderView;->moveSelectionCursor(II)V

    goto :goto_0

    .line 2937
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {p0, v4, v5}, Lcom/cerience/reader/app/RenderView;->activateLinkOnNonTouchEvent(FF)Z

    move-result v4

    if-nez v4, :cond_0

    .line 2938
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    div-int/lit8 v2, v4, 0x14

    .line 2939
    .local v2, "scrollMultiple":I
    mul-int v4, v0, v2

    mul-int v5, v1, v2

    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto :goto_0

    .line 2942
    .end local v2    # "scrollMultiple":I
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_7

    .line 2943
    iget v4, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-eq v4, v6, :cond_6

    .line 2944
    iget v4, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    if-ne v4, v7, :cond_7

    .line 2945
    :cond_6
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->clickSelectionCursor()V

    goto :goto_0

    .line 2950
    .end local v0    # "deltaX":I
    .end local v1    # "deltaY":I
    :cond_7
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    goto :goto_0
.end method

.method public pasteFromClipboard()V
    .locals 4

    .prologue
    .line 3896
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const-string v3, "clipboard"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    .line 3897
    .local v0, "clipboardManager":Landroid/text/ClipboardManager;
    if-eqz v0, :cond_0

    .line 3898
    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 3899
    .local v1, "text":Ljava/lang/CharSequence;
    if-eqz v1, :cond_0

    .line 3900
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/ObjectSelector;->setText(Ljava/lang/String;)V

    .line 3903
    .end local v1    # "text":Ljava/lang/CharSequence;
    :cond_0
    return-void
.end method

.method public performZoom(I)V
    .locals 5
    .param p1, "zoomLevel"    # I

    .prologue
    const/4 v4, 0x1

    .line 1565
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1567
    if-ne p1, v4, :cond_0

    .line 1568
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result p1

    .line 1569
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {p0, v0, p1, v1, v4}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 1570
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 1572
    :cond_1
    return-void
.end method

.method public performZoom(ILandroid/graphics/Point;)V
    .locals 17
    .param p1, "zoomLevel"    # I
    .param p2, "pagePt"    # Landroid/graphics/Point;

    .prologue
    .line 1575
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getZoomLevel()I

    move-result v4

    .line 1576
    .local v4, "curZoomLevel":I
    const/16 v6, 0x12c

    .line 1577
    .local v6, "duration":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .line 1579
    .local v11, "startTime":J
    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/app/RenderView;->doubleTapZooming:Z

    .line 1582
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Thread;->getPriority()I

    move-result v1

    .line 1583
    .local v1, "curPriority":I
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    const/16 v14, 0xa

    invoke-virtual {v13, v14}, Ljava/lang/Thread;->setPriority(I)V

    .line 1584
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Lcom/cerience/reader/pdf/CpdfRender;->setPriority(I)I

    move-result v9

    .line 1586
    .local v9, "pdfPriority":I
    new-instance v5, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1587
    .local v5, "decel":Landroid/view/animation/DecelerateInterpolator;
    :goto_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v13, :cond_0

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-nez v13, :cond_1

    .line 1608
    :cond_0
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/cerience/reader/app/RenderView;->doubleTapZooming:Z

    .line 1609
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 1610
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 1611
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13, v9}, Lcom/cerience/reader/pdf/CpdfRender;->setPriority(I)I

    .line 1612
    return-void

    .line 1588
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1590
    .local v2, "curTime":J
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/CpdfRender;->isBitmapCacheEnabled()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1591
    const/high16 v13, 0x3f800000    # 1.0f

    sub-long v14, v2, v11

    long-to-float v14, v14

    const/high16 v15, 0x43960000    # 300.0f

    div-float/2addr v14, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 1593
    .local v7, "interp":F
    :goto_1
    invoke-virtual {v5, v7}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v7

    .line 1595
    move/from16 v0, p1

    if-le v0, v4, :cond_3

    .line 1596
    sub-int v13, p1, v4

    int-to-float v13, v13

    mul-float/2addr v13, v7

    float-to-int v13, v13

    add-int v8, v4, v13

    .line 1598
    .local v8, "nextZoomLevel":I
    :goto_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v13, v13, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p2

    iget v14, v0, Landroid/graphics/Point;->x:I

    int-to-float v14, v14

    move-object/from16 v0, p2

    iget v15, v0, Landroid/graphics/Point;->y:I

    int-to-float v15, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v14, v15}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v10

    .line 1599
    .local v10, "screenPt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v13, v13, Lcom/cerience/reader/app/RenderState;->readMode:Z

    new-instance v14, Lcom/cerience/reader/render/XYPoint;

    iget v15, v10, Landroid/graphics/Point;->x:I

    iget v0, v10, Landroid/graphics/Point;->y:I

    move/from16 v16, v0

    invoke-direct/range {v14 .. v16}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    const/4 v15, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v13, v8, v14, v15}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 1600
    const/high16 v13, 0x3f800000    # 1.0f

    cmpg-float v13, v7, v13

    if-gez v13, :cond_0

    .line 1601
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 1592
    .end local v7    # "interp":F
    .end local v8    # "nextZoomLevel":I
    .end local v10    # "screenPt":Landroid/graphics/Point;
    :cond_2
    const/high16 v7, 0x3f800000    # 1.0f

    .restart local v7    # "interp":F
    goto :goto_1

    .line 1597
    :cond_3
    sub-int v13, v4, p1

    int-to-float v13, v13

    mul-float/2addr v13, v7

    float-to-int v13, v13

    sub-int v8, v4, v13

    .restart local v8    # "nextZoomLevel":I
    goto :goto_2
.end method

.method public performZoom(Lcom/cerience/reader/render/XYRect;)V
    .locals 5
    .param p1, "pageRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1557
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v2, :cond_0

    .line 1558
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getFitZoomLevel(Lcom/cerience/reader/render/XYRect;)I

    move-result v1

    .line 1559
    .local v1, "zoomLevel":I
    new-instance v0, Landroid/graphics/Point;

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, p1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-direct {v0, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 1560
    .local v0, "pagePt":Landroid/graphics/Point;
    invoke-virtual {p0, v1, v0}, Lcom/cerience/reader/app/RenderView;->performZoom(ILandroid/graphics/Point;)V

    .line 1562
    .end local v0    # "pagePt":Landroid/graphics/Point;
    .end local v1    # "zoomLevel":I
    :cond_0
    return-void
.end method

.method public postInvalidate()V
    .locals 0

    .prologue
    .line 5657
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5658
    return-void
.end method

.method public redrawAnnotations()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 5032
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v0, :cond_0

    .line 5033
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v1, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v2, v2, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->makeReflowAnnotationBlocks(III)V

    .line 5035
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 5036
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 5037
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    .line 5038
    return-void
.end method

.method public rotate(I)V
    .locals 2
    .param p1, "amount"    # I

    .prologue
    .line 1615
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    .line 1616
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    if-gez v0, :cond_1

    .line 1617
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    add-int/lit16 v1, v1, 0x168

    iput v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    .line 1620
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 1621
    return-void

    .line 1618
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v1, 0x168

    if-lt v0, v1, :cond_0

    .line 1619
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    add-int/lit16 v1, v1, -0x168

    iput v1, v0, Lcom/cerience/reader/app/RenderState;->rotation:I

    goto :goto_0
.end method

.method public saveModifiedAnnots(Ljava/lang/String;ZZ)V
    .locals 9
    .param p1, "pathName"    # Ljava/lang/String;
    .param p2, "commit"    # Z
    .param p3, "reopenAs"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    .line 608
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v0

    .line 609
    .local v0, "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 610
    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->explodePathName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 611
    .local v3, "parts":[Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v3, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/cerience/reader/app/RenderView;->UPDATES_FILE_EXT:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 613
    .local v2, "file":Ljava/io/File;
    :try_start_0
    new-instance v4, Lcom/cerience/reader/pdf/AnnotObjWriter;

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->getRepliGoVersion()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/AnnotObjWriter;-><init>(Lcom/cerience/reader/pdf/CpdfRender;Ljava/lang/String;)V

    .line 614
    .local v4, "writer":Lcom/cerience/reader/pdf/AnnotObjWriter;
    invoke-virtual {v4, v2, p3}, Lcom/cerience/reader/pdf/AnnotObjWriter;->writePDF(Ljava/io/File;Z)V

    .line 615
    if-eqz p2, :cond_1

    .line 617
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->pauseLoading()V

    .line 620
    const-class v6, Lcom/cerience/reader/app/SyncService;

    monitor-enter v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 621
    :try_start_1
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x1

    invoke-static {v5, v7, v2, v8}, Lcom/cerience/reader/app/Device;->append(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Z)V

    .line 620
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 623
    if-eqz p3, :cond_0

    .line 625
    :try_start_2
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/pdf/CpdfRender;->reopenAs(Ljava/lang/String;)V

    .line 626
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->markAnnotsSaved()V

    .line 628
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/AnnotObjWriter;->updateXRefTable()V

    .line 630
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->resumeLoading()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 638
    :cond_1
    if-eqz p2, :cond_2

    .line 640
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 642
    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 646
    :cond_2
    :goto_0
    if-eqz p2, :cond_3

    if-nez p3, :cond_4

    .line 649
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->clearNewObjectNums()V

    .line 653
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "parts":[Ljava/lang/String;
    .end local v4    # "writer":Lcom/cerience/reader/pdf/AnnotObjWriter;
    :cond_4
    return-void

    .line 620
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "parts":[Ljava/lang/String;
    .restart local v4    # "writer":Lcom/cerience/reader/pdf/AnnotObjWriter;
    :catchall_0
    move-exception v5

    :try_start_4
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 632
    .end local v4    # "writer":Lcom/cerience/reader/pdf/AnnotObjWriter;
    :catch_0
    move-exception v1

    .line 634
    .local v1, "e":Ljava/lang/Exception;
    :try_start_6
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->clearNewObjectNums()V

    .line 635
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 636
    .end local v1    # "e":Ljava/lang/Exception;
    :catchall_1
    move-exception v5

    .line 638
    if-eqz p2, :cond_5

    .line 640
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 642
    :try_start_7
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 646
    :cond_5
    :goto_1
    if-eqz p2, :cond_6

    if-nez p3, :cond_7

    .line 649
    :cond_6
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->clearNewObjectNums()V

    .line 651
    :cond_7
    throw v5

    .line 643
    :catch_1
    move-exception v6

    goto :goto_1

    .restart local v4    # "writer":Lcom/cerience/reader/pdf/AnnotObjWriter;
    :catch_2
    move-exception v5

    goto :goto_0
.end method

.method public saveRecent()V
    .locals 4

    .prologue
    .line 1626
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v2, :cond_0

    .line 1627
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-nez v2, :cond_0

    .line 1628
    new-instance v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    invoke-direct {v1}, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;-><init>()V

    .line 1629
    .local v1, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    iput-object v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->fileItem:Lcom/cerience/reader/app/FileItem;

    .line 1630
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    .line 1631
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iput-boolean v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->readMode:Z

    .line 1632
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_1

    .line 1633
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    .line 1642
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1643
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v2, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    .line 1644
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v2, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    .line 1645
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->rotation:I

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->rotation:I

    .line 1646
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/cerience/reader/app/RecentDocuments;->add(Landroid/content/Context;Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;)V

    .line 1648
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    :cond_0
    return-void

    .line 1636
    .restart local v1    # "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v3}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result v3

    if-ne v2, v3, :cond_2

    .line 1637
    const/4 v2, 0x1

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    goto :goto_0

    .line 1638
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    iput v2, v1, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    goto :goto_0
.end method

.method public scrollDelta(III)Z
    .locals 11
    .param p1, "dx"    # I
    .param p2, "dy"    # I
    .param p3, "hint"    # I

    .prologue
    .line 1700
    const/4 v5, 0x0

    .line 1702
    .local v5, "scrolled":Z
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-nez v7, :cond_1

    :cond_0
    move v6, v5

    .line 1800
    .end local v5    # "scrolled":Z
    .local v6, "scrolled":I
    :goto_0
    return v6

    .line 1706
    .end local v6    # "scrolled":I
    .restart local v5    # "scrolled":Z
    :cond_1
    const/4 v7, 0x4

    if-ne p3, v7, :cond_2

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v7

    if-eqz v7, :cond_2

    move v6, v5

    .line 1707
    .restart local v6    # "scrolled":I
    goto :goto_0

    .line 1709
    .end local v6    # "scrolled":I
    :cond_2
    const/4 v7, 0x6

    if-ne p3, v7, :cond_4

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v7

    if-nez v7, :cond_3

    .line 1710
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/cerience/reader/app/RenderView;->ignoreTrackballUntilTime:J

    cmp-long v7, v7, v9

    if-gez v7, :cond_4

    :cond_3
    move v6, v5

    .line 1711
    .restart local v6    # "scrolled":I
    goto :goto_0

    .line 1714
    .end local v6    # "scrolled":I
    :cond_4
    const/4 v7, 0x1

    if-eq p3, v7, :cond_7

    const/4 v7, 0x2

    if-eq p3, v7, :cond_7

    const/4 v7, 0x3

    if-eq p3, v7, :cond_7

    const/4 v0, 0x0

    .line 1716
    .local v0, "flinging":Z
    :goto_1
    if-nez v0, :cond_e

    const/4 v7, 0x5

    if-eq p3, v7, :cond_e

    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v7

    if-eqz v7, :cond_e

    .line 1717
    const/4 v2, 0x0

    .line 1718
    .local v2, "nextScreen":Z
    const/4 v4, 0x0

    .line 1719
    .local v4, "prevScreen":Z
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v7

    if-eqz v7, :cond_9

    .line 1720
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v7, v8, :cond_5

    .line 1721
    if-lez p2, :cond_8

    .line 1722
    const/4 v7, 0x1

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v2

    .line 1742
    :cond_5
    :goto_2
    if-nez v2, :cond_6

    if-eqz v4, :cond_e

    .line 1743
    :cond_6
    invoke-direct {p0, p3, p1, p2}, Lcom/cerience/reader/app/RenderView;->isTrackBallSlop(III)Z

    move-result v7

    if-eqz v7, :cond_d

    move v6, v5

    .line 1744
    .restart local v6    # "scrolled":I
    goto :goto_0

    .line 1714
    .end local v0    # "flinging":Z
    .end local v2    # "nextScreen":Z
    .end local v4    # "prevScreen":Z
    .end local v6    # "scrolled":I
    :cond_7
    const/4 v0, 0x1

    goto :goto_1

    .line 1724
    .restart local v0    # "flinging":Z
    .restart local v2    # "nextScreen":Z
    .restart local v4    # "prevScreen":Z
    :cond_8
    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v4

    .line 1727
    goto :goto_2

    .line 1728
    :cond_9
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v7, v8, :cond_b

    .line 1729
    if-lez p1, :cond_a

    .line 1730
    const/4 v7, 0x1

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v2

    .line 1731
    goto :goto_2

    .line 1732
    :cond_a
    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v4

    .line 1734
    goto :goto_2

    :cond_b
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v7, v8, :cond_5

    .line 1735
    if-lez p2, :cond_c

    .line 1736
    const/4 v7, 0x1

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v2

    .line 1737
    goto :goto_2

    .line 1738
    :cond_c
    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {p0, v7, v8}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v4

    goto :goto_2

    .line 1745
    :cond_d
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 1746
    const/4 v7, 0x0

    invoke-virtual {p0, v2, v7}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    .line 1747
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x1f4

    add-long/2addr v7, v9

    iput-wide v7, p0, Lcom/cerience/reader/app/RenderView;->ignoreTrackballUntilTime:J

    move v6, v5

    .line 1748
    .restart local v6    # "scrolled":I
    goto/16 :goto_0

    .line 1752
    .end local v2    # "nextScreen":Z
    .end local v4    # "prevScreen":Z
    .end local v6    # "scrolled":I
    :cond_e
    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v3, v7}, Lcom/cerience/reader/render/XYPoint;-><init>(Lcom/cerience/reader/render/XYPoint;)V

    .line 1753
    .local v3, "oldPos":Lcom/cerience/reader/render/XYPoint;
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v8, p1

    iput v8, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1754
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v8, p2

    iput v8, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1755
    if-nez v0, :cond_12

    const/4 v7, 0x5

    if-eq p3, v7, :cond_12

    const/4 v7, 0x0

    :goto_3
    invoke-direct {p0, v3, v7}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 1757
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v7

    if-eqz v7, :cond_16

    const/4 v7, 0x4

    if-eq p3, v7, :cond_f

    const/4 v7, 0x6

    if-ne p3, v7, :cond_16

    .line 1758
    :cond_f
    const/4 v1, -0x1

    .line 1759
    .local v1, "newPage":I
    iget v7, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v8, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ne v7, v8, :cond_10

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v7, v8, :cond_10

    .line 1760
    if-lez p1, :cond_13

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v8

    if-ge v7, v8, :cond_13

    .line 1761
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v7, 0x1

    .line 1765
    :cond_10
    :goto_4
    iget v7, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v8, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ne v7, v8, :cond_11

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v7, v8, :cond_11

    .line 1766
    if-lez p2, :cond_14

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v8

    if-ge v7, v8, :cond_14

    .line 1767
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v7, 0x1

    .line 1771
    :cond_11
    :goto_5
    const/4 v7, -0x1

    if-eq v1, v7, :cond_16

    .line 1772
    invoke-direct {p0, p3, p1, p2}, Lcom/cerience/reader/app/RenderView;->isTrackBallSlop(III)Z

    move-result v7

    if-eqz v7, :cond_15

    move v6, v5

    .line 1773
    .restart local v6    # "scrolled":I
    goto/16 :goto_0

    .line 1755
    .end local v1    # "newPage":I
    .end local v6    # "scrolled":I
    :cond_12
    const/4 v7, 0x1

    goto :goto_3

    .line 1762
    .restart local v1    # "newPage":I
    :cond_13
    if-gez p1, :cond_10

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v8, 0x1

    if-le v7, v8, :cond_10

    .line 1763
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v7, -0x1

    goto :goto_4

    .line 1768
    :cond_14
    if-gez p2, :cond_11

    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v8, 0x1

    if-le v7, v8, :cond_11

    .line 1769
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v7, -0x1

    goto :goto_5

    .line 1774
    :cond_15
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 1775
    const/4 v7, 0x1

    invoke-virtual {p0, v1, v7}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 1776
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x1f4

    add-long/2addr v7, v9

    iput-wide v7, p0, Lcom/cerience/reader/app/RenderView;->ignoreTrackballUntilTime:J

    move v6, v5

    .line 1777
    .restart local v6    # "scrolled":I
    goto/16 :goto_0

    .line 1781
    .end local v1    # "newPage":I
    .end local v6    # "scrolled":I
    :cond_16
    iget v7, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v8, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ne v7, v8, :cond_17

    iget v7, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    iget-object v8, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v8, Lcom/cerience/reader/render/XYPoint;->y:I

    if-eq v7, v8, :cond_18

    .line 1782
    :cond_17
    const/4 v5, 0x1

    .line 1784
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 1786
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isOverlayingScrollBars()Z

    move-result v7

    if-eqz v7, :cond_18

    .line 1787
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->awakenScrollBars()Z

    .line 1791
    :cond_18
    const/4 v7, 0x3

    if-eq p3, v7, :cond_19

    const/4 v7, 0x4

    if-eq p3, v7, :cond_19

    const/4 v7, 0x6

    if-ne p3, v7, :cond_1a

    .line 1792
    :cond_19
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToReadMode()Z

    move-result v7

    if-nez v7, :cond_1a

    .line 1793
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 1794
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->syncVisiblePage()Z

    .line 1798
    :cond_1a
    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    move v6, v5

    .line 1800
    .restart local v6    # "scrolled":I
    goto/16 :goto_0
.end method

.method public scrollScreenful(ZZ)Z
    .locals 8
    .param p1, "nextReflowPos"    # Z
    .param p2, "testOnly"    # Z

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1804
    const/4 v7, 0x0

    .line 1805
    .local v7, "success":Z
    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v6

    .line 1806
    .local v6, "pos":Lcom/cerience/reader/render/XYPoint;
    :goto_0
    if-eqz v6, :cond_4

    .line 1807
    if-nez p2, :cond_0

    .line 1808
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v6, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v2, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v3, v6, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v2, v3

    const/16 v3, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 1810
    :cond_0
    const/4 v7, 0x1

    .line 1822
    :cond_1
    :goto_1
    if-nez p2, :cond_2

    if-eqz v7, :cond_2

    .line 1823
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/app/RenderView;->activeLink:I

    .line 1825
    :cond_2
    return v7

    .line 1805
    .end local v6    # "pos":Lcom/cerience/reader/render/XYPoint;
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v6

    goto :goto_0

    .line 1811
    .restart local v6    # "pos":Lcom/cerience/reader/render/XYPoint;
    :cond_4
    if-eqz p1, :cond_6

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 1812
    if-nez p2, :cond_5

    .line 1813
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x9

    move-object v0, p0

    move v5, v4

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 1815
    :cond_5
    const/4 v7, 0x1

    .line 1816
    goto :goto_1

    :cond_6
    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 1817
    if-nez p2, :cond_7

    .line 1818
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x6

    move-object v0, p0

    move v5, v4

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 1820
    :cond_7
    const/4 v7, 0x1

    goto :goto_1
.end method

.method public scrollToLocation()V
    .locals 32

    .prologue
    .line 1831
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getType()I

    move-result v25

    .line 1832
    .local v25, "type":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getOptions()I

    move-result v16

    .line 1833
    .local v16, "opt":I
    if-eqz v25, :cond_3

    .line 1837
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v28, v0

    invoke-virtual/range {v27 .. v28}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 1838
    .local v7, "devRect":Lcom/cerience/reader/render/XYRect;
    const/16 v27, 0x1

    move/from16 v0, v25

    move/from16 v1, v27

    if-eq v0, v1, :cond_0

    .line 1839
    const/16 v27, 0x8

    move/from16 v0, v25

    move/from16 v1, v27

    if-eq v0, v1, :cond_0

    .line 1840
    const/16 v27, 0x5

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_7

    .line 1843
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v13

    .line 1844
    .local v13, "locRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v27, v0

    if-eqz v27, :cond_6

    .line 1845
    new-instance v26, Ljava/util/Vector;

    invoke-direct/range {v26 .. v26}, Ljava/util/Vector;-><init>()V

    .line 1846
    .local v26, "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    move-object/from16 v0, v26

    invoke-virtual {v0, v13}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1847
    const/16 v19, 0x0

    .line 1848
    .local v19, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    const/16 v27, 0x5

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_4

    .line 1849
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v29, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v30, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromTextRects(Ljava/util/Vector;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v19

    .line 1853
    :cond_1
    :goto_0
    if-eqz v19, :cond_2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v27, v0

    if-eqz v27, :cond_2

    .line 1854
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v28, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v27

    check-cast v27, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    move/from16 v1, v28

    move-object/from16 v2, v27

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v22

    .line 1855
    .local v22, "screenRect":Landroid/graphics/Rect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v27

    if-eqz v27, :cond_5

    .line 1856
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    move-object/from16 v0, v22

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1941
    .end local v13    # "locRect":Lcom/cerience/reader/render/XYRect;
    .end local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v22    # "screenRect":Landroid/graphics/Rect;
    .end local v26    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_2
    :goto_1
    const/16 v27, 0x1

    move/from16 v0, v27

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    .line 1942
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->reset()V

    .line 1943
    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move/from16 v2, v28

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 1945
    .end local v7    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_3
    return-void

    .line 1850
    .restart local v7    # "devRect":Lcom/cerience/reader/render/XYRect;
    .restart local v13    # "locRect":Lcom/cerience/reader/render/XYRect;
    .restart local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .restart local v26    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_4
    const/16 v27, 0x1

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_1

    .line 1851
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v29, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromImageRects(Ljava/util/Vector;ZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v19

    goto/16 :goto_0

    .line 1857
    .restart local v22    # "screenRect":Landroid/graphics/Rect;
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    move-object/from16 v0, v22

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_1

    .line 1860
    .end local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    .end local v22    # "screenRect":Landroid/graphics/Rect;
    .end local v26    # "xyRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    move-object/from16 v27, v0

    const/16 v28, 0xa

    invoke-static/range {v27 .. v28}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v18

    .line 1861
    .local v18, "pad":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v27, v0

    iget v0, v13, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    iget v0, v13, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v29, v0

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v21

    .line 1862
    .local v21, "screenPoint":Landroid/graphics/Point;
    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v27, v0

    sub-int v27, v27, v18

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v28, v0

    sub-int v28, v28, v18

    const/16 v29, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_1

    .line 1864
    .end local v13    # "locRect":Lcom/cerience/reader/render/XYRect;
    .end local v18    # "pad":I
    .end local v21    # "screenPoint":Landroid/graphics/Point;
    :cond_7
    const/16 v27, 0x9

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_9

    .line 1865
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v27

    if-eqz v27, :cond_8

    .line 1866
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_1

    .line 1867
    :cond_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_1

    .line 1868
    :cond_9
    const/16 v27, 0x6

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_b

    .line 1869
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v27

    if-eqz v27, :cond_a

    .line 1870
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v29, v0

    add-int v28, v28, v29

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v29

    sub-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_1

    .line 1871
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v29, v0

    add-int v28, v28, v29

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v29

    sub-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_1

    .line 1872
    :cond_b
    const/16 v27, 0x7

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_c

    .line 1873
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v11

    .line 1874
    .local v11, "locPoint":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1875
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_1

    .line 1876
    .end local v11    # "locPoint":Lcom/cerience/reader/render/XYPoint;
    :cond_c
    const/16 v27, 0x4

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_f

    .line 1877
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getRange()Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v12

    .line 1878
    .local v12, "locRange":Lcom/cerience/reader/blocker/ObjRange;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v29, v0

    move-object/from16 v0, v27

    move/from16 v1, v28

    move/from16 v2, v29

    invoke-virtual {v0, v12, v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getScrollOffset(Lcom/cerience/reader/blocker/ObjRange;IZ)Lcom/cerience/reader/render/XYPoint;

    move-result-object v15

    .line 1879
    .local v15, "offset":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v27, v0

    if-eqz v27, :cond_e

    .line 1880
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v27

    if-eqz v27, :cond_d

    .line 1881
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_1

    .line 1882
    :cond_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_1

    .line 1884
    :cond_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v27, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v21

    .line 1885
    .restart local v21    # "screenPoint":Landroid/graphics/Point;
    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v27, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v28, v0

    const/16 v29, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_1

    .line 1887
    .end local v12    # "locRange":Lcom/cerience/reader/blocker/ObjRange;
    .end local v15    # "offset":Lcom/cerience/reader/render/XYPoint;
    .end local v21    # "screenPoint":Landroid/graphics/Point;
    :cond_f
    const/16 v27, 0xa

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_13

    .line 1888
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v11

    .line 1890
    .restart local v11    # "locPoint":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v28, v0

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v30, v0

    invoke-virtual/range {v27 .. v30}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v6

    .line 1891
    .local v6, "devPoint":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v27, v0

    if-eqz v27, :cond_11

    .line 1892
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v28, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v29, v0

    move-object/from16 v0, v27

    move/from16 v1, v28

    move/from16 v2, v29

    invoke-virtual {v0, v6, v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getScrollOffset(Lcom/cerience/reader/render/XYPoint;IZ)Lcom/cerience/reader/render/XYPoint;

    move-result-object v15

    .line 1893
    .restart local v15    # "offset":Lcom/cerience/reader/render/XYPoint;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->isVerticalLayout()Z

    move-result v27

    if-eqz v27, :cond_10

    .line 1894
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v28, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1895
    const/16 v27, 0x1

    move/from16 v0, v16

    move/from16 v1, v27

    if-ne v0, v1, :cond_2

    .line 1897
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v28, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v29

    div-int/lit8 v29, v29, 0x2

    sub-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1898
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v28, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v29

    div-int/lit8 v29, v29, 0x2

    sub-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto/16 :goto_1

    .line 1901
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v27, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v28, v0

    iget v0, v15, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v29, v0

    add-int v28, v28, v29

    move/from16 v0, v28

    move-object/from16 v1, v27

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto/16 :goto_1

    .line 1904
    .end local v15    # "offset":Lcom/cerience/reader/render/XYPoint;
    :cond_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v27, v0

    iget v0, v6, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v28, v0

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    iget v0, v6, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v29, v0

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v21

    .line 1905
    .restart local v21    # "screenPoint":Landroid/graphics/Point;
    const/16 v27, 0x1

    move/from16 v0, v16

    move/from16 v1, v27

    if-ne v0, v1, :cond_12

    .line 1907
    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v27, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v28

    div-int/lit8 v28, v28, 0x2

    sub-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v21

    iput v0, v1, Landroid/graphics/Point;->x:I

    .line 1908
    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v27, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v28

    div-int/lit8 v28, v28, 0x2

    sub-int v27, v27, v28

    move/from16 v0, v27

    move-object/from16 v1, v21

    iput v0, v1, Landroid/graphics/Point;->y:I

    .line 1910
    :cond_12
    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->x:I

    move/from16 v27, v0

    move-object/from16 v0, v21

    iget v0, v0, Landroid/graphics/Point;->y:I

    move/from16 v28, v0

    const/16 v29, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_1

    .line 1912
    .end local v6    # "devPoint":Lcom/cerience/reader/render/XYPoint;
    .end local v11    # "locPoint":Lcom/cerience/reader/render/XYPoint;
    .end local v21    # "screenPoint":Landroid/graphics/Point;
    :cond_13
    const/16 v27, 0x2

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_15

    .line 1915
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/blocker/Location;->getString()Ljava/lang/String;

    move-result-object v23

    .line 1916
    .local v23, "searchLocation":Ljava/lang/String;
    const/16 v27, 0x3a

    move-object/from16 v0, v23

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1917
    .local v5, "colonIndex":I
    const/16 v27, 0x0

    move-object/from16 v0, v23

    move/from16 v1, v27

    invoke-virtual {v0, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v27

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 1918
    .local v10, "keywordIndex":I
    add-int/lit8 v27, v5, 0x1

    move-object/from16 v0, v23

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 1919
    .local v9, "keyword":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v28, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v28, v0

    invoke-virtual/range {v27 .. v28}, Lcom/cerience/reader/pdf/CpdfRender;->getPageText(I)Ljava/lang/String;

    move-result-object v20

    .line 1920
    .local v20, "pageText":Ljava/lang/String;
    if-eqz v20, :cond_2

    .line 1921
    const/16 v27, 0x12

    move/from16 v0, v27

    invoke-static {v9, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v17

    .line 1922
    .local v17, "p":Ljava/util/regex/Pattern;
    move-object/from16 v0, v17

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 1923
    .local v14, "m":Ljava/util/regex/Matcher;
    const/4 v8, 0x0

    .line 1924
    .local v8, "index":I
    :goto_2
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->find()Z

    move-result v27

    if-eqz v27, :cond_2

    .line 1925
    if-ne v8, v10, :cond_14

    .line 1926
    new-instance v27, Lcom/cerience/reader/blocker/ObjRange;

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->start()I

    move-result v28

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->end()I

    move-result v29

    add-int/lit8 v29, v29, -0x1

    invoke-direct/range {v27 .. v29}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 1927
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    move-object/from16 v28, v0

    const/16 v29, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v30, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v31, v0

    invoke-virtual/range {v27 .. v31}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v19

    .line 1928
    .restart local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->ensureVisible(Lcom/cerience/reader/blocker/PageRect;)V

    goto/16 :goto_1

    .line 1931
    .end local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    :cond_14
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 1934
    .end local v5    # "colonIndex":I
    .end local v8    # "index":I
    .end local v9    # "keyword":Ljava/lang/String;
    .end local v10    # "keywordIndex":I
    .end local v14    # "m":Ljava/util/regex/Matcher;
    .end local v17    # "p":Ljava/util/regex/Pattern;
    .end local v20    # "pageText":Ljava/lang/String;
    .end local v23    # "searchLocation":Ljava/lang/String;
    :cond_15
    const/16 v27, 0x3

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_2

    .line 1935
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/app/TTSHelper;->getObjRange()Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v24

    .line 1936
    .local v24, "ttsRange":Lcom/cerience/reader/blocker/ObjRange;
    if-eqz v24, :cond_2

    .line 1937
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v27, v0

    const/16 v28, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    move-object/from16 v0, v29

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v29, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v30, v0

    move-object/from16 v0, v30

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v30, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v24

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v19

    .line 1938
    .restart local v19    # "pageRect":Lcom/cerience/reader/blocker/PageRect;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->ensureVisible(Lcom/cerience/reader/blocker/PageRect;)V

    goto/16 :goto_1
.end method

.method scrollToPage(IZ)Z
    .locals 13
    .param p1, "pageNum"    # I
    .param p2, "animate"    # Z

    .prologue
    .line 1948
    const/4 v4, 0x0

    .line 1949
    .local v4, "dx":I
    const/4 v5, 0x0

    .line 1950
    .local v5, "dy":I
    const/4 v7, 0x5

    .line 1951
    .local v7, "minPagePad":I
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v10, p1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 1953
    .local v3, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->inFlingToPageMode()Z

    move-result v10

    if-eqz v10, :cond_13

    .line 1954
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v2

    .line 1955
    .local v2, "clientWidth":I
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v1

    .line 1956
    .local v1, "clientHeight":I
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->isHorizontalLayout()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 1958
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v10, v11

    add-int v6, v10, v7

    .line 1959
    .local v6, "leftDx":I
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v10, v2

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v10, v11

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v10, v11

    sub-int v8, v10, v7

    .line 1960
    .local v8, "rightDx":I
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-gt v10, v2, :cond_3

    .line 1962
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v12, v2, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v4, v10, v11

    .line 1977
    :cond_0
    :goto_0
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq p1, v10, :cond_1

    .line 1978
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-ge v10, v2, :cond_7

    .line 1980
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v12, v2, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v4, v10, v11

    .line 1988
    :goto_1
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-gt v10, v1, :cond_9

    .line 1990
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v12, v1, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v5, v10, v11

    .line 2046
    .end local v1    # "clientHeight":I
    .end local v2    # "clientWidth":I
    .end local v6    # "leftDx":I
    .end local v8    # "rightDx":I
    :cond_1
    :goto_2
    if-nez v4, :cond_2

    if-eqz v5, :cond_15

    .line 2047
    :cond_2
    if-eqz p2, :cond_14

    .line 2048
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->flingManager:Lcom/cerience/reader/app/FlingManager;

    const/16 v11, 0x1f4

    invoke-virtual {v10, v4, v5, v11}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 2049
    const/4 v10, 0x1

    iput-boolean v10, p0, Lcom/cerience/reader/app/RenderView;->scrollingToPage:Z

    .line 2055
    :goto_3
    const/4 v10, 0x1

    .line 2058
    :goto_4
    return v10

    .line 1963
    .restart local v1    # "clientHeight":I
    .restart local v2    # "clientWidth":I
    .restart local v6    # "leftDx":I
    .restart local v8    # "rightDx":I
    :cond_3
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-ge p1, v10, :cond_4

    .line 1965
    move v4, v8

    .line 1966
    goto :goto_0

    :cond_4
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-le p1, v10, :cond_5

    .line 1968
    move v4, v6

    .line 1969
    goto :goto_0

    :cond_5
    if-lez v8, :cond_6

    .line 1971
    move v4, v8

    .line 1972
    goto :goto_0

    :cond_6
    if-gez v6, :cond_0

    .line 1974
    move v4, v6

    goto :goto_0

    .line 1981
    :cond_7
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-le p1, v10, :cond_8

    .line 1983
    move v4, v6

    .line 1984
    goto :goto_1

    .line 1986
    :cond_8
    move v4, v8

    goto :goto_1

    .line 1993
    :cond_9
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v10, v11

    add-int v5, v10, v7

    .line 1996
    goto :goto_2

    .line 1998
    .end local v6    # "leftDx":I
    .end local v8    # "rightDx":I
    :cond_a
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v10, v11

    add-int v9, v10, v7

    .line 1999
    .local v9, "topDy":I
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v10, v1

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v10, v11

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v10, v11

    sub-int v0, v10, v7

    .line 2000
    .local v0, "bottomDy":I
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-gt v10, v1, :cond_c

    .line 2002
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v12, v1, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v5, v10, v11

    .line 2017
    :cond_b
    :goto_5
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq p1, v10, :cond_1

    .line 2018
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-ge v10, v1, :cond_10

    .line 2020
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v12, v1, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v5, v10, v11

    .line 2028
    :goto_6
    iget v10, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-ge v10, v2, :cond_12

    .line 2030
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v12, v2, v12

    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v11, v12

    sub-int v4, v10, v11

    .line 2031
    goto/16 :goto_2

    .line 2003
    :cond_c
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-ge p1, v10, :cond_d

    .line 2005
    move v5, v0

    .line 2006
    goto :goto_5

    :cond_d
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-le p1, v10, :cond_e

    .line 2008
    move v5, v9

    .line 2009
    goto :goto_5

    :cond_e
    if-lez v0, :cond_f

    .line 2011
    move v5, v0

    .line 2012
    goto :goto_5

    :cond_f
    if-gez v9, :cond_b

    .line 2014
    move v5, v9

    goto :goto_5

    .line 2021
    :cond_10
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-le p1, v10, :cond_11

    .line 2023
    move v5, v9

    .line 2024
    goto :goto_6

    .line 2026
    :cond_11
    move v5, v0

    goto :goto_6

    .line 2033
    :cond_12
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2037
    goto/16 :goto_2

    .line 2040
    .end local v0    # "bottomDy":I
    .end local v1    # "clientHeight":I
    .end local v2    # "clientWidth":I
    .end local v9    # "topDy":I
    :cond_13
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v10, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq p1, v10, :cond_1

    .line 2041
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v10, v11

    iget-object v11, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v11}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v11

    add-int v4, v10, v11

    .line 2042
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v10, v11

    iget-object v11, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v11}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v11

    add-int v5, v10, v11

    goto/16 :goto_2

    .line 2051
    :cond_14
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v11, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v11, v4

    iput v11, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2052
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v11, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v11, v5

    iput v11, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2053
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_3

    .line 2058
    :cond_15
    const/4 v10, 0x0

    goto/16 :goto_4
.end method

.method public selectAll()V
    .locals 8

    .prologue
    const v0, 0x7fffffff

    const/4 v5, 0x0

    .line 4622
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 4623
    .local v1, "pt1":Landroid/graphics/Point;
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    .line 4624
    .local v2, "pt2":Landroid/graphics/Point;
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v6, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v7, v6, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Lcom/cerience/reader/pdf/CpdfRender;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 4625
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v0, :cond_0

    .line 4626
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 4627
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 4631
    :goto_0
    return-void

    .line 4629
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v3, 0x7f0400cc

    invoke-static {v0, v3, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method

.method public setActionBarHelper(Lcom/cerience/reader/app/ActionBarHelper;)V
    .locals 0
    .param p1, "actionBarHelper"    # Lcom/cerience/reader/app/ActionBarHelper;

    .prologue
    .line 3798
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    .line 3799
    return-void
.end method

.method public setColorMode(II)V
    .locals 3
    .param p1, "backColor"    # I
    .param p2, "foreColor"    # I

    .prologue
    .line 2063
    new-instance v0, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v0, p1, p2}, Lcom/cerience/reader/render/ColorMode;-><init>(II)V

    .line 2066
    .local v0, "cm":Lcom/cerience/reader/render/ColorMode;
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 2067
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CpdfRender;->setColorMode(Lcom/cerience/reader/render/ColorMode;)V

    .line 2068
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 2071
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setBackColor(Landroid/content/Context;I)V

    .line 2072
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/cerience/reader/app/Prefs;->setForeColor(Landroid/content/Context;I)V

    .line 2073
    return-void
.end method

.method public setDrawMode(I)V
    .locals 10
    .param p1, "mode"    # I

    .prologue
    const/4 v8, 0x3

    const/4 v5, 0x2

    const/4 v7, 0x1

    const/4 v1, 0x4

    const/4 v2, 0x0

    .line 4868
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->allowAnnotationEdits()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4869
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v1, 0x7f040127

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 4950
    :cond_0
    :goto_0
    return-void

    .line 4874
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->passesReadOnlyCheck()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4877
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 4880
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 4882
    if-nez p1, :cond_2

    .line 4884
    new-instance v0, Lcom/cerience/reader/app/ObjectSelector;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto :goto_0

    .line 4885
    :cond_2
    if-ne p1, v5, :cond_3

    .line 4886
    new-instance v0, Lcom/cerience/reader/app/FreehandTool;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/FreehandTool;-><init>(Lcom/cerience/reader/app/RenderView;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto :goto_0

    .line 4887
    :cond_3
    if-ne p1, v7, :cond_4

    .line 4888
    new-instance v0, Lcom/cerience/reader/app/PointSelector;

    const/4 v1, 0x0

    new-instance v2, Lcom/cerience/reader/app/RenderView$17;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/RenderView$17;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/cerience/reader/app/PointSelector;-><init>(Lcom/cerience/reader/app/RenderView;Landroid/graphics/Point;Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto :goto_0

    .line 4894
    :cond_4
    const/16 v0, 0x8

    if-ne p1, v0, :cond_5

    .line 4895
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 4896
    iput v7, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 4897
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    .line 4898
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    .line 4899
    :cond_5
    const/16 v0, 0x9

    if-ne p1, v0, :cond_6

    .line 4900
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 4901
    iput v5, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 4902
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    .line 4903
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    .line 4904
    :cond_6
    const/16 v0, 0xa

    if-ne p1, v0, :cond_7

    .line 4905
    iput v1, p0, Lcom/cerience/reader/app/RenderView;->selectionMode:I

    .line 4906
    iput v8, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 4907
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtEvent:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    .line 4908
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->selectionPtOffset:Landroid/graphics/Point;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    .line 4909
    :cond_7
    if-ne p1, v8, :cond_8

    .line 4910
    new-instance v0, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingWidth(Landroid/content/Context;)F

    move-result v3

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v4

    .line 4911
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingFillColor(Landroid/content/Context;)I

    move-result v5

    new-instance v6, Lcom/cerience/reader/app/RenderView$18;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/RenderView$18;-><init>(Lcom/cerience/reader/app/RenderView;)V

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/RectSelector;-><init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 4910
    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto/16 :goto_0

    .line 4917
    :cond_8
    if-ne p1, v1, :cond_9

    .line 4918
    new-instance v0, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingWidth(Landroid/content/Context;)F

    move-result v3

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v4

    .line 4919
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getDrawingFillColor(Landroid/content/Context;)I

    move-result v5

    new-instance v6, Lcom/cerience/reader/app/RenderView$19;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/RenderView$19;-><init>(Lcom/cerience/reader/app/RenderView;)V

    move-object v1, p0

    move v2, v7

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/RectSelector;-><init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 4918
    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto/16 :goto_0

    .line 4925
    :cond_9
    const/4 v0, 0x5

    if-ne p1, v0, :cond_a

    .line 4926
    new-instance v3, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingWidth(Landroid/content/Context;)F

    move-result v6

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v7

    .line 4927
    new-instance v9, Lcom/cerience/reader/app/RenderView$20;

    invoke-direct {v9, p0}, Lcom/cerience/reader/app/RenderView$20;-><init>(Lcom/cerience/reader/app/RenderView;)V

    move-object v4, p0

    move v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/app/RectSelector;-><init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 4926
    iput-object v3, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto/16 :goto_0

    .line 4933
    :cond_a
    const/4 v0, 0x6

    if-ne p1, v0, :cond_b

    .line 4934
    new-instance v3, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingWidth(Landroid/content/Context;)F

    move-result v6

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getDrawingColor(Landroid/content/Context;)I

    move-result v7

    .line 4935
    new-instance v9, Lcom/cerience/reader/app/RenderView$21;

    invoke-direct {v9, p0}, Lcom/cerience/reader/app/RenderView$21;-><init>(Lcom/cerience/reader/app/RenderView;)V

    move-object v4, p0

    move v5, v8

    move v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/cerience/reader/app/RectSelector;-><init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 4934
    iput-object v3, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto/16 :goto_0

    .line 4941
    :cond_b
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 4942
    new-instance v0, Lcom/cerience/reader/app/RectSelector;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getTextBoxBorderWidth(Landroid/content/Context;)F

    move-result v3

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getTextBoxColor(Landroid/content/Context;)I

    move-result v4

    .line 4943
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getTextBoxFillColor(Landroid/content/Context;)I

    move-result v5

    new-instance v6, Lcom/cerience/reader/app/RenderView$22;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/RenderView$22;-><init>(Lcom/cerience/reader/app/RenderView;)V

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/RectSelector;-><init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 4942
    iput-object v0, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    goto/16 :goto_0
.end method

.method public setOverlayBars(Lcom/cerience/reader/app/OverlayBars;)V
    .locals 1
    .param p1, "ob"    # Lcom/cerience/reader/app/OverlayBars;

    .prologue
    .line 3012
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    .line 3013
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/OverlayBars;->init(Lcom/cerience/reader/app/RenderView;)V

    .line 3014
    return-void
.end method

.method public setReadMode(Z)V
    .locals 3
    .param p1, "readMode"    # Z

    .prologue
    const/4 v2, 0x0

    .line 2076
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 2077
    if-nez p1, :cond_0

    .line 2080
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getOrientationZoomLevel()I

    move-result v1

    iput v1, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    .line 2082
    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 2083
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v0}, Lcom/cerience/reader/app/Toolbar;->update()V

    .line 2084
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2085
    return-void

    .line 2082
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v0, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_0
.end method

.method public setSearchColor(I)V
    .locals 0
    .param p1, "color"    # I

    .prologue
    .line 2088
    iput p1, p0, Lcom/cerience/reader/app/RenderView;->searchColor:I

    .line 2089
    return-void
.end method

.method public setSearchRange(Lcom/cerience/reader/blocker/ObjRange;)V
    .locals 0
    .param p1, "searchRange"    # Lcom/cerience/reader/blocker/ObjRange;

    .prologue
    .line 2092
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->searchRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 2093
    return-void
.end method

.method public setSelectionTool(I)V
    .locals 0
    .param p1, "tool"    # I

    .prologue
    .line 4863
    iput p1, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    .line 4864
    return-void
.end method

.method setToolLineWidth(F)V
    .locals 3
    .param p1, "lineWidth"    # F

    .prologue
    .line 4783
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v1, v1, Lcom/cerience/reader/app/AnnotSelector;

    if-eqz v1, :cond_3

    .line 4784
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v1, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4785
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setBorderWidth(F)V

    .line 4786
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    .line 4787
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setTextBoxBorderWidth(Landroid/content/Context;F)V

    .line 4796
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_0
    :goto_0
    return-void

    .line 4788
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v1

    const/16 v2, 0x12

    if-ne v1, v2, :cond_2

    .line 4789
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setFreehandWidth(Landroid/content/Context;F)V

    goto :goto_0

    .line 4790
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setDrawingWidth(Landroid/content/Context;F)V

    goto :goto_0

    .line 4791
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v1, v1, Lcom/cerience/reader/app/FreehandTool;

    if-eqz v1, :cond_4

    .line 4792
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setFreehandWidth(Landroid/content/Context;F)V

    goto :goto_0

    .line 4793
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    instance-of v1, v1, Lcom/cerience/reader/app/RectSelector;

    if-eqz v1, :cond_0

    .line 4794
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cerience/reader/app/Prefs;->setDrawingWidth(Landroid/content/Context;F)V

    goto :goto_0
.end method

.method public setToolbar(Lcom/cerience/reader/app/Toolbar;)V
    .locals 1
    .param p1, "tb"    # Lcom/cerience/reader/app/Toolbar;

    .prologue
    .line 3098
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    .line 3099
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/Toolbar;->init(Lcom/cerience/reader/app/RenderView;)V

    .line 3100
    return-void
.end method

.method public showAnnotDeleteDialog()V
    .locals 10

    .prologue
    const v9, 0x7f0400ed

    const v8, 0x7f0400c8

    const v7, 0x7f040028

    const v6, 0x7f040025

    const/4 v5, 0x0

    .line 4953
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->allowAnnotationEdits()Z

    move-result v3

    if-nez v3, :cond_1

    .line 4954
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v4, 0x7f040127

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 5005
    :cond_0
    :goto_0
    return-void

    .line 4955
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3

    .line 4956
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getConfirmBeforeDeletingComments(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 4957
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4958
    .local v1, "dlg":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v6}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 4959
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4960
    new-instance v3, Lcom/cerience/reader/app/RenderView$23;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/RenderView$23;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v1, v9, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4972
    const/4 v3, 0x0

    invoke-virtual {v1, v8, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4973
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 4976
    .end local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    :cond_2
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v3, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v3}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4977
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->removeAnnotObj(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 4978
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 4979
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->redrawAnnotations()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 4980
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :catch_0
    move-exception v2

    .line 4981
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    const v4, 0x7f040045

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 4984
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_3
    iget v3, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    .line 4986
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getConfirmBeforeDeletingComments(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 4987
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4988
    .restart local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v6}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 4989
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4990
    new-instance v3, Lcom/cerience/reader/app/RenderView$24;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/RenderView$24;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-virtual {v1, v9, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4997
    const/4 v3, 0x0

    invoke-virtual {v1, v8, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4998
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0

    .line 5001
    .end local v1    # "dlg":Landroid/app/AlertDialog$Builder;
    :cond_5
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 5002
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0
.end method

.method public showBookmarksPopup()V
    .locals 2

    .prologue
    .line 3038
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    if-nez v0, :cond_0

    .line 3039
    new-instance v1, Lcom/cerience/reader/app/BookmarksPopup;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {v1, v0, p0}, Lcom/cerience/reader/app/BookmarksPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    .line 3041
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->bookmarksPopup:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup;->show()V

    .line 3042
    return-void
.end method

.method public showColorPicker(I)V
    .locals 7
    .param p1, "type"    # I

    .prologue
    .line 4634
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView;->getToolColor(I)I

    move-result v3

    .line 4635
    .local v3, "color":I
    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 v4, 0x1

    .line 4636
    .local v4, "isFillColor":Z
    :goto_0
    if-eqz v4, :cond_1

    const v6, 0x7f040067

    .line 4638
    .local v6, "titleId":I
    :goto_1
    new-instance v0, Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/cerience/reader/app/RenderView$13;

    invoke-direct {v5, p0, p1}, Lcom/cerience/reader/app/RenderView$13;-><init>(Lcom/cerience/reader/app/RenderView;I)V

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/ColorPickerDialog;-><init>(Landroid/content/Context;Ljava/lang/String;IZLcom/cerience/reader/app/ColorPickerDialog$OnColorChangeListener;)V

    .line 4647
    .local v0, "dlg":Lcom/cerience/reader/app/ColorPickerDialog;
    invoke-virtual {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->show()V

    .line 4648
    return-void

    .line 4635
    .end local v0    # "dlg":Lcom/cerience/reader/app/ColorPickerDialog;
    .end local v4    # "isFillColor":Z
    .end local v6    # "titleId":I
    :cond_0
    const/4 v4, 0x0

    goto :goto_0

    .line 4637
    .restart local v4    # "isFillColor":Z
    :cond_1
    const v6, 0x7f04005e

    goto :goto_1
.end method

.method public showCommentsPopup()V
    .locals 2

    .prologue
    .line 3046
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    if-nez v0, :cond_0

    .line 3047
    new-instance v1, Lcom/cerience/reader/app/CommentsPopup;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {v1, v0, p0}, Lcom/cerience/reader/app/CommentsPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    .line 3049
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->commentsPopup:Lcom/cerience/reader/app/CommentsPopup;

    invoke-virtual {v0}, Lcom/cerience/reader/app/CommentsPopup;->show()V

    .line 3050
    return-void
.end method

.method public showFontSizePicker()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    .line 4799
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v4, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 4800
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    instance-of v4, v0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    if-eqz v4, :cond_0

    .line 4801
    const/16 v4, 0x9

    new-array v3, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 4802
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400a3

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 4803
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v5, 0x7f0400a4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    const/4 v4, 0x2

    .line 4804
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400a5

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x3

    .line 4805
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400a7

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x4

    .line 4806
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400a8

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x5

    .line 4807
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400a9

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x6

    .line 4808
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400aa

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x7

    .line 4809
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400ab

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/16 v4, 0x8

    .line 4810
    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v6, 0x7f0400ac

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 4812
    .local v3, "items":[Ljava/lang/String;
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4813
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    const v4, 0x7f040068

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 4814
    new-instance v4, Lcom/cerience/reader/app/RenderView$15;

    invoke-direct {v4, p0, v0}, Lcom/cerience/reader/app/RenderView$15;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4835
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    .line 4836
    .local v2, "dlg":Landroid/app/AlertDialog;
    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4838
    .end local v1    # "builder":Landroid/app/AlertDialog$Builder;
    .end local v2    # "dlg":Landroid/app/AlertDialog;
    .end local v3    # "items":[Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public showNoteDialog()V
    .locals 5

    .prologue
    .line 4841
    const/4 v1, 0x0

    .line 4842
    .local v1, "text":Ljava/lang/String;
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-eqz v2, :cond_2

    .line 4843
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selectionText:Ljava/lang/String;

    .line 4847
    :goto_0
    if-nez v1, :cond_0

    .line 4848
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    .line 4850
    :cond_0
    new-instance v0, Lcom/cerience/reader/app/NoteDialog;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/cerience/reader/app/RenderView$16;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/RenderView$16;-><init>(Lcom/cerience/reader/app/RenderView;)V

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/cerience/reader/app/NoteDialog;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;)V

    .line 4859
    .local v0, "dlg":Lcom/cerience/reader/app/NoteDialog;
    invoke-virtual {v0}, Lcom/cerience/reader/app/NoteDialog;->show()V

    .line 4860
    return-void

    .line 4843
    .end local v0    # "dlg":Lcom/cerience/reader/app/NoteDialog;
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 4845
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ObjectSelector;->getText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public showOverlayBars(Z)V
    .locals 3
    .param p1, "show"    # Z

    .prologue
    .line 3017
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/app/OverlayBars;->show(Z)Z

    move-result v0

    .line 3018
    .local v0, "success":Z
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "hidden"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3019
    if-nez p1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getToolbarPinned(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3020
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 3022
    :cond_1
    if-eqz v0, :cond_2

    .line 3023
    if-eqz p1, :cond_3

    .line 3024
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    const v2, 0x7f0a0005

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/ActionBarHelper;->showActionBar(I)V

    .line 3025
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->updateActionBar()V

    .line 3030
    :cond_2
    :goto_0
    return-void

    .line 3027
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ActionBarHelper;->hideActionBar()V

    goto :goto_0
.end method

.method public showSearchPopup()V
    .locals 2

    .prologue
    .line 3071
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    if-nez v0, :cond_0

    .line 3072
    new-instance v1, Lcom/cerience/reader/app/SearchPopup;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {v1, v0, p0}, Lcom/cerience/reader/app/SearchPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    .line 3078
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->searchPopup:Lcom/cerience/reader/app/SearchPopup;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->show(Ljava/lang/String;)V

    .line 3079
    return-void
.end method

.method public showThicknessPicker()V
    .locals 9

    .prologue
    .line 4721
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderView;->allowNoBorderWidth()Z

    move-result v0

    .line 4722
    .local v0, "allowNoBorder":Z
    if-eqz v0, :cond_1

    const/16 v2, 0xd

    .line 4723
    .local v2, "count":I
    :goto_0
    new-array v6, v2, [Ljava/lang/String;

    .line 4724
    .local v6, "items":[Ljava/lang/String;
    const/4 v4, 0x0

    .line 4725
    .local v4, "i":I
    if-eqz v0, :cond_0

    .line 4726
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400c9

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    move v4, v5

    .line 4727
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_0
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f04009b

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4728
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f04009c

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4729
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f04009d

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4730
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f04009e

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4731
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f04009f

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4732
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a0

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4733
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a1

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4734
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a2

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4735
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a3

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4736
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a4

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4737
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a5

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 4738
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    iget-object v7, p0, Lcom/cerience/reader/app/RenderView;->res:Landroid/content/res/Resources;

    const v8, 0x7f0400a6

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    .line 4740
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v1, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4741
    .local v1, "builder":Landroid/app/AlertDialog$Builder;
    const v7, 0x7f040086

    invoke-virtual {v1, v7}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 4742
    new-instance v7, Lcom/cerience/reader/app/RenderView$14;

    invoke-direct {v7, p0, v0}, Lcom/cerience/reader/app/RenderView$14;-><init>(Lcom/cerience/reader/app/RenderView;Z)V

    invoke-virtual {v1, v6, v7}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4770
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    .line 4771
    .local v3, "dlg":Landroid/app/AlertDialog;
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 4772
    return-void

    .line 4722
    .end local v1    # "builder":Landroid/app/AlertDialog$Builder;
    .end local v2    # "count":I
    .end local v3    # "dlg":Landroid/app/AlertDialog;
    .end local v4    # "i":I
    .end local v6    # "items":[Ljava/lang/String;
    :cond_1
    const/16 v2, 0xc

    goto/16 :goto_0
.end method

.method public showViewPopup()V
    .locals 3

    .prologue
    .line 3083
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    if-nez v0, :cond_0

    .line 3084
    new-instance v1, Lcom/cerience/reader/app/ViewPopup;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {v1, v0, p0}, Lcom/cerience/reader/app/ViewPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    iput-object v1, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    .line 3086
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->viewPopup:Lcom/cerience/reader/app/ViewPopup;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    const v2, 0x7f070082

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/ViewPopup;->show(Lcom/cerience/reader/app/ActionBarHelper;I)V

    .line 3087
    return-void
.end method

.method public startActionMode()V
    .locals 4

    .prologue
    .line 3802
    const/4 v0, -0x1

    .line 3803
    .local v0, "menuResId":I
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionBlockObj:Lcom/cerience/reader/blocker/BlockObj;

    if-nez v2, :cond_0

    .line 3805
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selectionRange:Lcom/cerience/reader/blocker/ObjRange;

    if-eqz v2, :cond_5

    .line 3806
    iget v2, p0, Lcom/cerience/reader/app/RenderView;->selectionTool:I

    if-eqz v2, :cond_3

    .line 3807
    const/high16 v0, 0x7f0a0000

    .line 3831
    :cond_0
    :goto_0
    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    .line 3832
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ActionBarHelper;->inActionMode()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ActionBarHelper;->getActionModeMenuResId()I

    move-result v2

    if-eq v2, v0, :cond_2

    .line 3833
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/app/ActionBarHelper;->startActionMode(I)V

    .line 3838
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 3839
    return-void

    .line 3809
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_4

    .line 3810
    const v0, 0x7f0a000a

    .line 3813
    :goto_1
    goto :goto_0

    .line 3811
    :cond_4
    const v0, 0x7f0a0009

    goto :goto_1

    .line 3813
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_b

    .line 3814
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v2, Lcom/cerience/reader/app/AnnotSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector;->getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v1

    .line 3815
    .local v1, "selectedAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/4 v3, 0x7

    if-ne v2, v3, :cond_6

    .line 3816
    const v0, 0x7f0a0008

    .line 3817
    goto :goto_0

    :cond_6
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0xb

    if-eq v2, v3, :cond_7

    .line 3818
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_7

    .line 3819
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0x12

    if-ne v2, v3, :cond_8

    .line 3820
    :cond_7
    const v0, 0x7f0a0004

    .line 3821
    goto :goto_0

    :cond_8
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0xc

    if-eq v2, v3, :cond_9

    .line 3822
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_a

    .line 3823
    :cond_9
    const v0, 0x7f0a0007

    .line 3824
    goto :goto_0

    .line 3825
    :cond_a
    const/high16 v0, 0x7f0a0000

    .line 3827
    goto :goto_0

    .end local v1    # "selectedAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_b
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v2}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 3828
    const v0, 0x7f0a0003

    goto/16 :goto_0
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 5674
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5675
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 5667
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->surfaceValid:Z

    .line 5668
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5669
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 5679
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/RenderView;->surfaceValid:Z

    .line 5680
    return-void
.end method

.method syncVisiblePage()Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 2096
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v3, :cond_0

    iget-boolean v3, p0, Lcom/cerience/reader/app/RenderView;->allowPageSync:Z

    if-eqz v3, :cond_0

    .line 2097
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v0

    .line 2098
    .local v0, "mostVisiblePage":I
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq v0, v3, :cond_0

    .line 2100
    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 2104
    .end local v0    # "mostVisiblePage":I
    :goto_0
    return v1

    :cond_0
    move v1, v2

    goto :goto_0
.end method

.method public undoEdit()V
    .locals 3

    .prologue
    .line 5042
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 5043
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    check-cast v1, Lcom/cerience/reader/app/FreehandTool;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FreehandTool;->getDrawingPaths()Ljava/util/Vector;

    move-result-object v0

    .line 5044
    .local v0, "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 5045
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    .line 5046
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5047
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 5053
    .end local v0    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_0
    :goto_0
    return-void

    .line 5049
    .restart local v0    # "drawingPaths":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0
.end method

.method public updateActionBar()V
    .locals 1

    .prologue
    .line 3842
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper;->isActionBarVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->actionBarHelper:Lcom/cerience/reader/app/ActionBarHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper;->inActionMode()Z

    .line 3846
    :cond_0
    return-void
.end method

.method public updateAnnotAuthor()V
    .locals 5

    .prologue
    .line 3476
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    .line 3477
    .local v1, "annotList":Lcom/cerience/reader/cpdf/PdfAnnotList;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3478
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v2

    .line 3479
    .local v2, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 3480
    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 3481
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isNew()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getAuthor()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    .line 3482
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getAuthor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->setAuthor(Ljava/lang/String;)V

    .line 3485
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v2    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    :cond_0
    return-void
.end method

.method public updateLayout()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 2110
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "cont"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2111
    const v1, 0x20001

    .line 2118
    .local v1, "layout":I
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getLayout()I

    move-result v4

    if-eq v1, v4, :cond_0

    .line 2119
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4, v9}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v2

    .line 2120
    .local v2, "mostVisiblePage":I
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iput v1, v4, Lcom/cerience/reader/app/RenderState;->layout:I

    .line 2121
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/render/RenderContext;->setLayout(I)V

    .line 2123
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v4, v4, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v4, :cond_4

    .line 2124
    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v4}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v4

    neg-int v4, v4

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v5}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v5

    neg-int v5, v5

    invoke-direct {v3, v4, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 2125
    .local v3, "refPt":Lcom/cerience/reader/render/XYPoint;
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    const/4 v5, 0x2

    invoke-virtual {p0, v8, v4, v3, v5}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 2137
    .end local v3    # "refPt":Lcom/cerience/reader/render/XYPoint;
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 2140
    .end local v2    # "mostVisiblePage":I
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "hidden"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 2141
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 2147
    :cond_1
    :goto_2
    return-void

    .line 2112
    .end local v1    # "layout":I
    :cond_2
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "horz"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2113
    const v1, 0x10002

    .line 2114
    .restart local v1    # "layout":I
    goto :goto_0

    .line 2115
    .end local v1    # "layout":I
    :cond_3
    const v1, 0x20002

    .restart local v1    # "layout":I
    goto :goto_0

    .line 2128
    .restart local v2    # "mostVisiblePage":I
    :cond_4
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq v2, v4, :cond_5

    .line 2130
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v4, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 2131
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 2132
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 2134
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_5
    invoke-direct {p0, v9, v7}, Lcom/cerience/reader/app/RenderView;->validateScroll(Lcom/cerience/reader/render/XYPoint;Z)V

    .line 2135
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/render/RenderContext;->updateScroll(Lcom/cerience/reader/render/XYPoint;)V

    goto :goto_1

    .line 2142
    .end local v2    # "mostVisiblePage":I
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->overlayBars:Lcom/cerience/reader/app/OverlayBars;

    invoke-virtual {v4}, Lcom/cerience/reader/app/OverlayBars;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    .line 2143
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v4, v8}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    move-result v4

    if-nez v4, :cond_1

    .line 2144
    iget-object v4, p0, Lcom/cerience/reader/app/RenderView;->toolbar:Lcom/cerience/reader/app/Toolbar;

    invoke-virtual {v4}, Lcom/cerience/reader/app/Toolbar;->update()V

    goto :goto_2
.end method

.method public updateSiblingViews(Z)V
    .locals 1
    .param p1, "invalidateOnly"    # Z

    .prologue
    .line 2150
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView;->ctx:Landroid/content/Context;

    check-cast v0, Lcom/cerience/reader/app/RenderScreen;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/RenderScreen;->updateSiblingViews(Z)V

    .line 2151
    return-void
.end method

.method public zoomIn()V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 2297
    const/4 v1, 0x1

    invoke-direct {p0, v2, v1}, Lcom/cerience/reader/app/RenderView;->getNewViewLevel(IZ)I

    move-result v0

    .line 2298
    .local v0, "newLevel":I
    if-eq v0, v2, :cond_0

    .line 2299
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    .line 2300
    :cond_0
    return-void
.end method

.method public zoomOut()V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 2303
    const/4 v1, 0x0

    invoke-direct {p0, v2, v1}, Lcom/cerience/reader/app/RenderView;->getNewViewLevel(IZ)I

    move-result v0

    .line 2304
    .local v0, "newLevel":I
    if-eq v0, v2, :cond_0

    .line 2305
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    .line 2306
    :cond_0
    return-void
.end method
