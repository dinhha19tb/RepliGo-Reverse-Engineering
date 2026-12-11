.class public Lcom/cerience/reader/app/CommentsPopup;
.super Lcom/cerience/reader/app/ActionBarPopup;
.source "CommentsPopup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;,
        Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;
    }
.end annotation


# instance fields
.field private cancelled:Z

.field private comments:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;"
        }
    .end annotation
.end field

.field private commentsAdapter:Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

.field private footerProgress:Landroid/widget/ProgressBar;

.field private footerSubtitle:Landroid/widget/TextView;

.field private footerTitle:Landroid/widget/TextView;

.field private footerView:Landroid/view/View;

.field private listView:Landroid/widget/ListView;

.field private loadingPageNum:I

.field private loadingThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
    .locals 6
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    const/4 v5, 0x0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ActionBarPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    .line 48
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->comments:Ljava/util/Vector;

    .line 60
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f030014

    invoke-virtual {v2, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 61
    .local v1, "view":Landroid/view/View;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/CommentsPopup;->setContentView(Landroid/view/View;)V

    .line 64
    const v2, 0x102000a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->listView:Landroid/widget/ListView;

    .line 67
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 68
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f03001b

    invoke-virtual {v0, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerView:Landroid/view/View;

    .line 69
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerView:Landroid/view/View;

    const v3, 0x7f070038

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerProgress:Landroid/widget/ProgressBar;

    .line 70
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerView:Landroid/view/View;

    const v3, 0x7f070039

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerTitle:Landroid/widget/TextView;

    .line 71
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerView:Landroid/view/View;

    const v3, 0x7f07003a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->footerSubtitle:Landroid/widget/TextView;

    .line 72
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup;->footerView:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v5, v4}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 75
    new-instance v2, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;-><init>(Lcom/cerience/reader/app/CommentsPopup;)V

    iput-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->commentsAdapter:Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    .line 76
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/CommentsPopup;->commentsAdapter:Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 78
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/CommentsPopup$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/CommentsPopup$1;-><init>(Lcom/cerience/reader/app/CommentsPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 88
    new-instance v2, Lcom/cerience/reader/app/CommentsPopup$2;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/CommentsPopup$2;-><init>(Lcom/cerience/reader/app/CommentsPopup;)V

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/CommentsPopup;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 95
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->clearComments()V

    .line 96
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->comments:Ljava/util/Vector;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 155
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->stopLoading()V

    return-void
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->footerSubtitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/ProgressBar;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->footerProgress:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/CommentsPopup;)I
    .locals 1

    .prologue
    .line 49
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingPageNum:I

    return v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/CommentsPopup;)Z
    .locals 1

    .prologue
    .line 55
    iget-boolean v0, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z

    return v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 169
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->updateProgress()V

    return-void
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/CommentsPopup;)Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->commentsAdapter:Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    return-object v0
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/CommentsPopup;I)V
    .locals 0

    .prologue
    .line 49
    iput p1, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingPageNum:I

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/CommentsPopup;Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 50
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/CommentsPopup;)Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->footerTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method private clearComments()V
    .locals 1

    .prologue
    .line 99
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->stopLoading()V

    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->comments:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    .line 101
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->commentsAdapter:Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    invoke-virtual {v0}, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->notifyDataSetChanged()V

    .line 102
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingPageNum:I

    .line 103
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->updateProgress()V

    .line 104
    return-void
.end method

.method private startLoading()V
    .locals 1

    .prologue
    .line 124
    new-instance v0, Lcom/cerience/reader/app/CommentsPopup$3;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/CommentsPopup$3;-><init>(Lcom/cerience/reader/app/CommentsPopup;)V

    iput-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    .line 152
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 153
    return-void
.end method

.method private declared-synchronized stopLoading()V
    .locals 2

    .prologue
    .line 156
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 157
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 163
    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 167
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 160
    :catch_0
    move-exception v0

    .line 163
    const/4 v0, 0x0

    :try_start_3
    iput-boolean v0, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 156
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 161
    :catch_1
    move-exception v0

    .line 163
    const/4 v0, 0x0

    :try_start_4
    iput-boolean v0, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    goto :goto_0

    .line 162
    :catchall_1
    move-exception v0

    .line 163
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/CommentsPopup;->cancelled:Z

    .line 164
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingThread:Ljava/lang/Thread;

    .line 165
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0
.end method

.method private updateProgress()V
    .locals 2

    .prologue
    .line 170
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/cerience/reader/app/CommentsPopup$4;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/CommentsPopup$4;-><init>(Lcom/cerience/reader/app/CommentsPopup;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 206
    return-void
.end method


# virtual methods
.method public show()V
    .locals 4

    .prologue
    .line 107
    invoke-virtual {p0}, Lcom/cerience/reader/app/CommentsPopup;->getIdealWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/CommentsPopup;->setWidth(I)V

    .line 108
    invoke-virtual {p0}, Lcom/cerience/reader/app/CommentsPopup;->getAvailableHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/CommentsPopup;->setHeight(I)V

    .line 112
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->clearComments()V

    .line 114
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingPageNum:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup;->loadingPageNum:I

    iget v1, p0, Lcom/cerience/reader/app/CommentsPopup;->totalPages:I

    if-gt v0, v1, :cond_0

    .line 115
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->startLoading()V

    .line 119
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/16 v1, 0x35

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/cerience/reader/app/CommentsPopup;->getTopPosition()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/cerience/reader/app/CommentsPopup;->showAtLocation(Landroid/view/View;III)V

    .line 120
    return-void

    .line 117
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/app/CommentsPopup;->updateProgress()V

    goto :goto_0
.end method
