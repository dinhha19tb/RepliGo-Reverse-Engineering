.class public Lcom/cerience/reader/app/SearchPopup;
.super Lcom/cerience/reader/app/ActionBarPopup;
.source "SearchPopup.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/SearchPopup$SearchResult;,
        Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;,
        Lcom/cerience/reader/app/SearchPopup$SearchResultView;
    }
.end annotation


# static fields
.field private static final MIN_KEYWORD_LENGTH:I = 0x3

.field private static final MSG_SEARCH_CHANGED:I = 0x1


# instance fields
.field private cancelled:Z

.field private clearBtn:Landroid/widget/ImageButton;

.field private footerProgress:Landroid/widget/ProgressBar;

.field private footerSubtitle:Landroid/widget/TextView;

.field private footerTitle:Landroid/widget/TextView;

.field private footerView:Landroid/view/View;

.field private handler:Landroid/os/Handler;

.field private keyword:Ljava/lang/String;

.field private listView:Landroid/widget/ListView;

.field private searchAdapter:Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

.field private searchEdit:Landroid/widget/EditText;

.field private searchPageNum:I

.field private searchResults:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/SearchPopup$SearchResult;",
            ">;"
        }
    .end annotation
.end field

.field private searchThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
    .locals 6
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ActionBarPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    .line 57
    const-string v2, ""

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    .line 64
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchResults:Ljava/util/Vector;

    .line 70
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->handler:Landroid/os/Handler;

    .line 75
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 76
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f030024

    invoke-virtual {v0, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 77
    .local v1, "view":Landroid/view/View;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/SearchPopup;->setContentView(Landroid/view/View;)V

    .line 79
    new-instance v2, Lcom/cerience/reader/app/SearchPopup$1;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/SearchPopup$1;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/SearchPopup;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 87
    const v2, 0x102000a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    .line 88
    const v2, 0x7f03001b

    invoke-virtual {v0, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerView:Landroid/view/View;

    .line 89
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerView:Landroid/view/View;

    const v3, 0x7f070038

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerProgress:Landroid/widget/ProgressBar;

    .line 90
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerView:Landroid/view/View;

    const v3, 0x7f070039

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerTitle:Landroid/widget/TextView;

    .line 91
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerView:Landroid/view/View;

    const v3, 0x7f07003a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->footerSubtitle:Landroid/widget/TextView;

    .line 92
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/SearchPopup;->footerView:Landroid/view/View;

    invoke-virtual {v2, v3, v4, v5}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 95
    new-instance v2, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchAdapter:Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    .line 96
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/SearchPopup;->searchAdapter:Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 99
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$2;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$2;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 106
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$3;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$3;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 115
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$4;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$4;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 123
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$5;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$5;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 136
    const v2, 0x7f070057

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    .line 137
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$6;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$6;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 148
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$7;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$7;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 161
    const v2, 0x7f070058

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->clearBtn:Landroid/widget/ImageButton;

    .line 162
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->clearBtn:Landroid/widget/ImageButton;

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 163
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->clearBtn:Landroid/widget/ImageButton;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$8;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/SearchPopup$8;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchResults:Ljava/util/Vector;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 276
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->stopSearching()V

    return-void
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/SearchPopup;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;I)Ljava/util/Vector;
    .locals 1

    .prologue
    .line 503
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/SearchPopup;->search(Ljava/lang/String;I)Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$12(Lcom/cerience/reader/app/SearchPopup;)Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchAdapter:Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    return-object v0
.end method

.method static synthetic access$13(Lcom/cerience/reader/app/SearchPopup;I)V
    .locals 0

    .prologue
    .line 61
    iput p1, p0, Lcom/cerience/reader/app/SearchPopup;->searchPageNum:I

    return-void
.end method

.method static synthetic access$14(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 62
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$15(Lcom/cerience/reader/app/SearchPopup;)Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$16(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->footerTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$17(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->footerSubtitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$18(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/ProgressBar;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->footerProgress:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/SearchPopup;Lcom/cerience/reader/app/SearchPopup$SearchResult;I)V
    .locals 0

    .prologue
    .line 490
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/SearchPopup;->goToSearchResult(Lcom/cerience/reader/app/SearchPopup$SearchResult;I)V

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/SearchPopup;Z)V
    .locals 0

    .prologue
    .line 232
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/SearchPopup;->showVirtualKeyboard(Z)V

    return-void
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/SearchPopup;Z)V
    .locals 0

    .prologue
    .line 193
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/SearchPopup;->handleTextChanged(Z)V

    return-void
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/SearchPopup;)I
    .locals 1

    .prologue
    .line 61
    iget v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchPageNum:I

    return v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/SearchPopup;)Z
    .locals 1

    .prologue
    .line 69
    iget-boolean v0, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    return v0
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 291
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->updateProgress()V

    return-void
.end method

.method private clearSearchResults()V
    .locals 1

    .prologue
    .line 175
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->stopSearching()V

    .line 176
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchResults:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    .line 177
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchAdapter:Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->notifyDataSetChanged()V

    .line 178
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchPageNum:I

    .line 179
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->updateProgress()V

    .line 180
    return-void
.end method

.method private goToSearchResult(Lcom/cerience/reader/app/SearchPopup$SearchResult;I)V
    .locals 6
    .param p1, "sr"    # Lcom/cerience/reader/app/SearchPopup$SearchResult;
    .param p2, "color"    # I

    .prologue
    const/4 v4, 0x0

    .line 491
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/app/RenderView;->setSearchColor(I)V

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getKeyword()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 493
    .local v3, "findLocation":Ljava/lang/String;
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {p1}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getPageNum()I

    move-result v1

    const/4 v2, 0x2

    move v5, v4

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 495
    return-void
.end method

.method private handleTextChanged(Z)V
    .locals 8
    .param p1, "fromUser"    # Z

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 195
    .local v1, "text":Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 196
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->handler:Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 197
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->clearSearchResults()V

    .line 198
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 199
    .local v0, "msg":Landroid/os/Message;
    iput v4, v0, Landroid/os/Message;->what:I

    .line 200
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 201
    iget-object v5, p0, Lcom/cerience/reader/app/SearchPopup;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_2

    const/16 v2, 0x3e8

    :goto_0
    int-to-long v6, v2

    invoke-virtual {v5, v0, v6, v7}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 202
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->clearBtn:Landroid/widget/ImageButton;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    move v3, v4

    :cond_0
    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 203
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getSearchRange()Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 204
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/RenderView;->setSearchRange(Lcom/cerience/reader/blocker/ObjRange;)V

    .line 205
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 208
    .end local v0    # "msg":Landroid/os/Message;
    :cond_1
    return-void

    .restart local v0    # "msg":Landroid/os/Message;
    :cond_2
    move v2, v3

    .line 201
    goto :goto_0
.end method

.method private search(Ljava/lang/String;I)Ljava/util/Vector;
    .locals 29
    .param p1, "keyword"    # Ljava/lang/String;
    .param p2, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/SearchPopup$SearchResult;",
            ">;"
        }
    .end annotation

    .prologue
    .line 504
    new-instance v25, Ljava/util/Vector;

    invoke-direct/range {v25 .. v25}, Ljava/util/Vector;-><init>()V

    .line 505
    .local v25, "sr":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/SearchPopup$SearchResult;>;"
    if-eqz p1, :cond_0

    .line 506
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/SearchPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->loadPageText(I)Ljava/lang/String;

    move-result-object v23

    .line 507
    .local v23, "pageText":Ljava/lang/String;
    if-eqz v23, :cond_0

    .line 508
    invoke-static {}, Ljava/text/BreakIterator;->getSentenceInstance()Ljava/text/BreakIterator;

    move-result-object v24

    .line 509
    .local v24, "sbi":Ljava/text/BreakIterator;
    move-object/from16 v0, v24

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 510
    const/16 v2, 0x12

    move-object/from16 v0, p1

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v22

    .line 511
    .local v22, "p":Ljava/util/regex/Pattern;
    invoke-virtual/range {v22 .. v23}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v20

    .line 512
    .local v20, "m":Ljava/util/regex/Matcher;
    const/4 v6, 0x0

    .line 513
    .local v6, "index":I
    :goto_0
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-nez v2, :cond_1

    .line 585
    .end local v6    # "index":I
    .end local v20    # "m":Ljava/util/regex/Matcher;
    .end local v22    # "p":Ljava/util/regex/Pattern;
    .end local v23    # "pageText":Ljava/lang/String;
    .end local v24    # "sbi":Ljava/text/BreakIterator;
    :cond_0
    return-object v25

    .line 515
    .restart local v6    # "index":I
    .restart local v20    # "m":Ljava/util/regex/Matcher;
    .restart local v22    # "p":Ljava/util/regex/Pattern;
    .restart local v23    # "pageText":Ljava/lang/String;
    .restart local v24    # "sbi":Ljava/text/BreakIterator;
    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_7

    .line 518
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    add-int/lit8 v26, v2, 0x1

    .line 519
    .local v26, "start":I
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    add-int/lit8 v15, v2, -0x1

    .line 524
    .local v15, "end":I
    :goto_1
    move-object/from16 v0, v24

    move/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/text/BreakIterator;->preceding(I)I

    move-result v12

    .line 525
    .local v12, "contextStart":I
    const/4 v2, -0x1

    if-ne v12, v2, :cond_2

    .line 526
    const/4 v12, 0x0

    .line 527
    :cond_2
    move-object/from16 v0, v24

    invoke-virtual {v0, v15}, Ljava/text/BreakIterator;->following(I)I

    move-result v11

    .line 528
    .local v11, "contextEnd":I
    const/4 v2, -0x1

    if-ne v11, v2, :cond_3

    .line 529
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->length()I

    move-result v11

    .line 530
    :cond_3
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    sub-int v8, v2, v12

    .line 532
    .local v8, "offset":I
    const/4 v14, 0x0

    .line 533
    .local v14, "ellipseBefore":Z
    const/16 v21, 0xa

    .line 534
    .local v21, "maxBreaks":I
    move-object/from16 v0, v23

    invoke-virtual {v0, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v27

    .line 535
    .local v27, "temp":Ljava/lang/String;
    invoke-static {}, Ljava/text/BreakIterator;->getWordInstance()Ljava/text/BreakIterator;

    move-result-object v28

    .line 536
    .local v28, "wbi":Ljava/text/BreakIterator;
    move-object/from16 v0, v28

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 537
    const/16 v16, 0x0

    .line 538
    .local v16, "i":I
    move-object/from16 v0, v28

    invoke-virtual {v0, v8}, Ljava/text/BreakIterator;->preceding(I)I

    move-result v18

    .line 539
    .local v18, "j":I
    :goto_2
    const/4 v2, -0x1

    move/from16 v0, v18

    if-ne v0, v2, :cond_8

    .line 549
    :goto_3
    const/4 v13, 0x0

    .line 550
    .local v13, "ellipseAfter":Z
    invoke-static {}, Ljava/text/BreakIterator;->getWordInstance()Ljava/text/BreakIterator;

    move-result-object v28

    .line 551
    move-object/from16 v0, v28

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 552
    const/16 v16, 0x0

    .line 553
    move-object/from16 v0, v28

    invoke-virtual {v0, v8}, Ljava/text/BreakIterator;->following(I)I

    move-result v18

    .line 554
    :goto_4
    const/4 v2, -0x1

    move/from16 v0, v18

    if-ne v0, v2, :cond_a

    .line 563
    :goto_5
    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 564
    .local v7, "text":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v19

    .line 565
    .local v19, "len":I
    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->length()I

    move-result v2

    move/from16 v0, v19

    if-ge v0, v2, :cond_4

    .line 566
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    .line 567
    .local v10, "ch":C
    const/16 v16, 0x0

    .line 568
    :goto_6
    move-object/from16 v0, v27

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v10, v2, :cond_c

    .line 574
    .end local v10    # "ch":C
    :cond_4
    if-eqz v14, :cond_5

    .line 575
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 576
    add-int/lit8 v8, v8, 0x3

    .line 578
    :cond_5
    if-eqz v13, :cond_6

    .line 579
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 581
    :cond_6
    new-instance v2, Lcom/cerience/reader/app/SearchPopup$SearchResult;

    add-int/lit8 v17, v6, 0x1

    .end local v6    # "index":I
    .local v17, "index":I
    const/4 v9, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/app/SearchPopup$SearchResult;-><init>(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;IILjava/lang/String;ILcom/cerience/reader/app/SearchPopup$SearchResult;)V

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    move/from16 v6, v17

    .end local v17    # "index":I
    .restart local v6    # "index":I
    goto/16 :goto_0

    .line 521
    .end local v7    # "text":Ljava/lang/String;
    .end local v8    # "offset":I
    .end local v11    # "contextEnd":I
    .end local v12    # "contextStart":I
    .end local v13    # "ellipseAfter":Z
    .end local v14    # "ellipseBefore":Z
    .end local v15    # "end":I
    .end local v16    # "i":I
    .end local v18    # "j":I
    .end local v19    # "len":I
    .end local v21    # "maxBreaks":I
    .end local v26    # "start":I
    .end local v27    # "temp":Ljava/lang/String;
    .end local v28    # "wbi":Ljava/text/BreakIterator;
    :cond_7
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->start()I

    move-result v26

    .line 522
    .restart local v26    # "start":I
    invoke-virtual/range {v20 .. v20}, Ljava/util/regex/Matcher;->end()I

    move-result v15

    .restart local v15    # "end":I
    goto/16 :goto_1

    .line 540
    .restart local v8    # "offset":I
    .restart local v11    # "contextEnd":I
    .restart local v12    # "contextStart":I
    .restart local v14    # "ellipseBefore":Z
    .restart local v16    # "i":I
    .restart local v18    # "j":I
    .restart local v21    # "maxBreaks":I
    .restart local v27    # "temp":Ljava/lang/String;
    .restart local v28    # "wbi":Ljava/text/BreakIterator;
    :cond_8
    add-int/lit8 v16, v16, 0x1

    move/from16 v0, v16

    move/from16 v1, v21

    if-ne v0, v1, :cond_9

    .line 541
    move-object/from16 v0, v27

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v27

    .line 542
    sub-int v8, v8, v18

    .line 543
    const/4 v14, 0x1

    .line 544
    goto/16 :goto_3

    .line 546
    :cond_9
    invoke-virtual/range {v28 .. v28}, Ljava/text/BreakIterator;->previous()I

    move-result v18

    goto/16 :goto_2

    .line 555
    .restart local v13    # "ellipseAfter":Z
    :cond_a
    add-int/lit8 v16, v16, 0x1

    move/from16 v0, v16

    move/from16 v1, v21

    if-ne v0, v1, :cond_b

    .line 556
    const/4 v2, 0x0

    move-object/from16 v0, v27

    move/from16 v1, v18

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v27

    .line 557
    const/4 v13, 0x1

    .line 558
    goto/16 :goto_5

    .line 560
    :cond_b
    invoke-virtual/range {v28 .. v28}, Ljava/text/BreakIterator;->next()I

    move-result v18

    goto/16 :goto_4

    .line 569
    .restart local v7    # "text":Ljava/lang/String;
    .restart local v10    # "ch":C
    .restart local v19    # "len":I
    :cond_c
    add-int/lit8 v8, v8, -0x1

    .line 570
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_6
.end method

.method private showVirtualKeyboard(Z)V
    .locals 4
    .param p1, "show"    # Z

    .prologue
    .line 233
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    new-instance v1, Lcom/cerience/reader/app/SearchPopup$9;

    invoke-direct {v1, p0, p1}, Lcom/cerience/reader/app/SearchPopup$9;-><init>(Lcom/cerience/reader/app/SearchPopup;Z)V

    .line 243
    const-wide/16 v2, 0x64

    .line 233
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 244
    return-void
.end method

.method private startSearching()V
    .locals 2

    .prologue
    .line 248
    new-instance v0, Lcom/cerience/reader/app/SearchPopup$10;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/SearchPopup$10;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    iput-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    .line 272
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 273
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 274
    return-void
.end method

.method private stopSearching()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 277
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 278
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    .line 279
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 281
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    iput-boolean v1, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    .line 286
    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    .line 289
    :cond_0
    :goto_0
    return-void

    .line 282
    :catch_0
    move-exception v0

    .line 285
    iput-boolean v1, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    .line 286
    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    goto :goto_0

    .line 283
    :catch_1
    move-exception v0

    .line 285
    iput-boolean v1, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    .line 286
    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    goto :goto_0

    .line 284
    :catchall_0
    move-exception v0

    .line 285
    iput-boolean v1, p0, Lcom/cerience/reader/app/SearchPopup;->cancelled:Z

    .line 286
    iput-object v2, p0, Lcom/cerience/reader/app/SearchPopup;->searchThread:Ljava/lang/Thread;

    .line 287
    throw v0
.end method

.method private updateProgress()V
    .locals 2

    .prologue
    .line 292
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/cerience/reader/app/SearchPopup$11;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/SearchPopup$11;-><init>(Lcom/cerience/reader/app/SearchPopup;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 327
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v2, 0x1

    .line 184
    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v2, :cond_0

    .line 185
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    .line 186
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    .line 187
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->startSearching()V

    .line 190
    :cond_0
    return v2
.end method

.method public show(Ljava/lang/String;)V
    .locals 4
    .param p1, "keywordA"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 211
    invoke-virtual {p0}, Lcom/cerience/reader/app/SearchPopup;->getIdealWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/SearchPopup;->setWidth(I)V

    .line 212
    invoke-virtual {p0}, Lcom/cerience/reader/app/SearchPopup;->getAvailableHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/SearchPopup;->setHeight(I)V

    .line 214
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 216
    invoke-direct {p0, v3}, Lcom/cerience/reader/app/SearchPopup;->handleTextChanged(Z)V

    .line 217
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    .line 229
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/16 v1, 0x35

    invoke-virtual {p0}, Lcom/cerience/reader/app/SearchPopup;->getTopPosition()I

    move-result v2

    invoke-virtual {p0, v0, v1, v3, v2}, Lcom/cerience/reader/app/SearchPopup;->showAtLocation(Landroid/view/View;III)V

    .line 230
    return-void

    .line 218
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchPageNum:I

    if-lt v0, v2, :cond_1

    iget v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchPageNum:I

    iget v1, p0, Lcom/cerience/reader/app/SearchPopup;->totalPages:I

    if-gt v0, v1, :cond_1

    .line 219
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->keyword:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_1

    .line 220
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    .line 221
    invoke-direct {p0}, Lcom/cerience/reader/app/SearchPopup;->startSearching()V

    goto :goto_0

    .line 222
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchResults:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_2

    .line 223
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->searchEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 224
    invoke-direct {p0, v2}, Lcom/cerience/reader/app/SearchPopup;->showVirtualKeyboard(Z)V

    goto :goto_0

    .line 226
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    goto :goto_0
.end method
