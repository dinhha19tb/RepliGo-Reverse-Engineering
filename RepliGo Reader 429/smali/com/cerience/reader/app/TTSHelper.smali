.class public Lcom/cerience/reader/app/TTSHelper;
.super Ljava/lang/Object;
.source "TTSHelper.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;
.implements Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;
    }
.end annotation


# instance fields
.field private active:Z

.field private highlightColor:I

.field private objRange:Lcom/cerience/reader/blocker/ObjRange;

.field private orientation:I

.field private orientationLocked:Z

.field private pageText:Ljava/lang/String;

.field private renderView:Lcom/cerience/reader/app/RenderView;

.field private selectedText:Ljava/lang/String;

.field private sentenceBreaker:Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

.field private textToSpeech:Landroid/speech/tts/TextToSpeech;

.field private toast:Landroid/widget/Toast;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 2
    .param p1, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    .line 47
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060014

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/TTSHelper;->highlightColor:I

    .line 48
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/TTSHelper;)Z
    .locals 1

    .prologue
    .line 35
    iget-boolean v0, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    return v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->selectedText:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/TTSHelper;I)Z
    .locals 1

    .prologue
    .line 129
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/TTSHelper;->isVisible(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->sentenceBreaker:Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 42
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper;->selectedText:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/TTSHelper;)Landroid/speech/tts/TextToSpeech;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    return-object v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/TTSHelper;)Lcom/cerience/reader/blocker/ObjRange;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->objRange:Lcom/cerience/reader/blocker/ObjRange;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/TTSHelper;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 41
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper;->pageText:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/TTSHelper;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->pageText:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/TTSHelper;Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;)V
    .locals 0

    .prologue
    .line 43
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper;->sentenceBreaker:Lcom/cerience/reader/app/TTSHelper$SentenceBreaker;

    return-void
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/TTSHelper;Lcom/cerience/reader/blocker/ObjRange;)V
    .locals 0

    .prologue
    .line 40
    iput-object p1, p0, Lcom/cerience/reader/app/TTSHelper;->objRange:Lcom/cerience/reader/blocker/ObjRange;

    return-void
.end method

.method private isVisible(I)Z
    .locals 10
    .param p1, "pos"    # I

    .prologue
    const/4 v4, 0x0

    .line 130
    new-instance v1, Lcom/cerience/reader/blocker/ObjRange;

    invoke-direct {v1, p1, p1}, Lcom/cerience/reader/blocker/ObjRange;-><init>(II)V

    .line 131
    .local v1, "range":Lcom/cerience/reader/blocker/ObjRange;
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 132
    iget-object v6, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v6

    iget-object v7, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v7}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v7

    .line 131
    invoke-virtual {v5, v1, v4, v6, v7}, Lcom/cerience/reader/pdf/CpdfRender;->getPageRectFromObjRange(Lcom/cerience/reader/blocker/ObjRange;ZZI)Lcom/cerience/reader/blocker/PageRect;

    move-result-object v0

    .line 133
    .local v0, "pageRect":Lcom/cerience/reader/blocker/PageRect;
    if-eqz v0, :cond_0

    iget-object v5, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    if-lez v5, :cond_0

    .line 134
    iget-object v5, v0, Lcom/cerience/reader/blocker/PageRect;->rects:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/XYRect;

    .line 135
    .local v3, "userRect":Lcom/cerience/reader/render/XYRect;
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    iget-object v6, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v6

    .line 136
    iget v7, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v3, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    int-to-float v7, v7

    iget v8, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, v3, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    int-to-float v8, v8

    .line 135
    invoke-virtual {v5, v6, v7, v8}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v2

    .line 137
    .local v2, "screenPt":Landroid/graphics/Point;
    iget v5, v2, Landroid/graphics/Point;->x:I

    if-ltz v5, :cond_0

    iget v5, v2, Landroid/graphics/Point;->x:I

    iget-object v6, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v6

    if-gt v5, v6, :cond_0

    .line 138
    iget v5, v2, Landroid/graphics/Point;->y:I

    if-ltz v5, :cond_0

    iget v5, v2, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v6

    if-gt v5, v6, :cond_0

    .line 139
    const/4 v4, 0x1

    .line 142
    .end local v2    # "screenPt":Landroid/graphics/Point;
    .end local v3    # "userRect":Lcom/cerience/reader/render/XYRect;
    :cond_0
    return v4
.end method


# virtual methods
.method public cancel()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 51
    monitor-enter p0

    .line 52
    :try_start_0
    iget-boolean v3, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    if-eqz v3, :cond_5

    .line 53
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    .line 55
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    if-eqz v1, :cond_0

    .line 56
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->cancel()V

    .line 57
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    .line 60
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_1

    .line 61
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 62
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 63
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    .line 66
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/app/TTSHelper;->orientationLocked:Z

    if-eqz v1, :cond_2

    .line 68
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    iget v3, p0, Lcom/cerience/reader/app/TTSHelper;->orientation:I

    invoke-virtual {v1, v3}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 69
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/TTSHelper;->orientationLocked:Z

    .line 73
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 74
    .local v0, "activity":Landroid/app/Activity;
    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getKeepScreenOn(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Utils;->setKeepScreenOn(Landroid/app/Activity;Z)V

    .line 76
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->objRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 77
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->pageText:Ljava/lang/String;

    .line 78
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->selectedText:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 79
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 80
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->selectedText:Ljava/lang/String;

    .line 84
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "hidden"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 85
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getToolbarPinned(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 86
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getToolbar()Lcom/cerience/reader/app/Toolbar;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 89
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 91
    monitor-exit p0

    move v1, v2

    .line 93
    .end local v0    # "activity":Landroid/app/Activity;
    :goto_0
    return v1

    :cond_5
    monitor-exit p0

    goto :goto_0

    .line 51
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getHightlightColor()I
    .locals 1

    .prologue
    .line 98
    iget v0, p0, Lcom/cerience/reader/app/TTSHelper;->highlightColor:I

    return v0
.end method

.method public getObjRange()Lcom/cerience/reader/blocker/ObjRange;
    .locals 1

    .prologue
    .line 102
    iget-boolean v0, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->objRange:Lcom/cerience/reader/blocker/ObjRange;

    .line 105
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isActive(Z)Z
    .locals 5
    .param p1, "showToast"    # Z

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 109
    iget-boolean v2, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    if-eqz v2, :cond_2

    .line 110
    if-eqz p1, :cond_1

    .line 111
    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    if-nez v2, :cond_0

    .line 112
    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 113
    iget-object v3, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0400b5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    .line 115
    iget-object v2, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    const/16 v3, 0x10

    invoke-virtual {v2, v3, v1, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 117
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->toast:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 121
    :cond_1
    :goto_0
    return v0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public next()V
    .locals 2

    .prologue
    .line 213
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cerience/reader/app/TTSHelper$2;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/TTSHelper$2;-><init>(Lcom/cerience/reader/app/TTSHelper;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 275
    return-void
.end method

.method public onInit(I)V
    .locals 10
    .param p1, "status"    # I

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 147
    if-nez p1, :cond_2

    .line 149
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 150
    .local v0, "activity":Landroid/app/Activity;
    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getReadAloudLang(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v4

    .line 151
    .local v4, "locale":Ljava/util/Locale;
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v5, v4}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v3

    .line 152
    .local v3, "langAvail":I
    if-eqz v3, :cond_0

    .line 153
    if-eq v3, v7, :cond_0

    .line 154
    if-ne v3, v9, :cond_4

    .line 156
    :cond_0
    iput-boolean v7, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    .line 159
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v5, p0}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceCompletedListener(Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;)I

    .line 162
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getReadAloudLang(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 165
    invoke-static {v0, v7}, Lcom/cerience/reader/app/Utils;->setKeepScreenOn(Landroid/app/Activity;Z)V

    .line 168
    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/app/TTSHelper;->orientation:I

    .line 169
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v1, v5, Landroid/content/res/Configuration;->orientation:I

    .line 170
    .local v1, "curOrientation":I
    if-ne v1, v9, :cond_3

    .line 171
    invoke-virtual {v0, v8}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 172
    iput-boolean v7, p0, Lcom/cerience/reader/app/TTSHelper;->orientationLocked:Z

    .line 180
    :cond_1
    :goto_0
    iget-object v5, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    if-eqz v5, :cond_2

    .line 181
    invoke-virtual {p0}, Lcom/cerience/reader/app/TTSHelper;->next()V

    .line 201
    .end local v0    # "activity":Landroid/app/Activity;
    .end local v1    # "curOrientation":I
    .end local v3    # "langAvail":I
    .end local v4    # "locale":Ljava/util/Locale;
    :cond_2
    :goto_1
    return-void

    .line 173
    .restart local v0    # "activity":Landroid/app/Activity;
    .restart local v1    # "curOrientation":I
    .restart local v3    # "langAvail":I
    .restart local v4    # "locale":Ljava/util/Locale;
    :cond_3
    if-ne v1, v7, :cond_1

    .line 174
    invoke-virtual {v0, v7}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 175
    iput-boolean v7, p0, Lcom/cerience/reader/app/TTSHelper;->orientationLocked:Z

    goto :goto_0

    .line 183
    .end local v1    # "curOrientation":I
    :cond_4
    const/4 v5, -0x1

    if-ne v3, v5, :cond_5

    .line 185
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 186
    .local v2, "dlg":Landroid/app/AlertDialog$Builder;
    const v5, 0x7f040025

    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 187
    const v5, 0x7f04004a

    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 188
    const v5, 0x7f0400ed

    new-instance v6, Lcom/cerience/reader/app/TTSHelper$1;

    invoke-direct {v6, p0, v0}, Lcom/cerience/reader/app/TTSHelper$1;-><init>(Lcom/cerience/reader/app/TTSHelper;Landroid/app/Activity;)V

    invoke-virtual {v2, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 195
    const v5, 0x7f0400c8

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 196
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    .line 198
    .end local v2    # "dlg":Landroid/app/AlertDialog$Builder;
    :cond_5
    const v5, 0x7f040049

    invoke-static {v0, v5, v8}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_1
.end method

.method public onUtteranceCompleted(Ljava/lang/String;)V
    .locals 1
    .param p1, "utteranceId"    # Ljava/lang/String;

    .prologue
    .line 205
    iget-boolean v0, p0, Lcom/cerience/reader/app/TTSHelper;->active:Z

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {p0}, Lcom/cerience/reader/app/TTSHelper;->next()V

    .line 208
    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 279
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getToolbar()Lcom/cerience/reader/app/Toolbar;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Toolbar;->show(Z)Z

    .line 280
    iget-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    .line 281
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/cerience/reader/app/TTSHelper;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lcom/cerience/reader/app/TTSHelper;->textToSpeech:Landroid/speech/tts/TextToSpeech;

    .line 285
    :goto_0
    return-void

    .line 283
    :cond_0
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/TTSHelper;->onInit(I)V

    goto :goto_0
.end method
