.class public Lcom/cerience/reader/app/BookmarksPopup;
.super Lcom/cerience/reader/app/ActionBarPopup;
.source "BookmarksPopup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;,
        Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    }
.end annotation


# instance fields
.field private indent:I

.field private listView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
    .locals 5
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    const/4 v4, 0x0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ActionBarPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    .line 45
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f030011

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 46
    .local v1, "view":Landroid/view/View;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->setContentView(Landroid/view/View;)V

    .line 48
    const v2, 0x102000a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    .line 49
    new-instance v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Landroid/content/Context;)V

    .line 50
    .local v0, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 51
    invoke-direct {p0, v4}, Lcom/cerience/reader/app/BookmarksPopup;->expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 53
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    new-instance v3, Lcom/cerience/reader/app/BookmarksPopup$1;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/BookmarksPopup$1;-><init>(Lcom/cerience/reader/app/BookmarksPopup;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 75
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->activity:Landroid/app/Activity;

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->indent:I

    .line 76
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/BookmarksPopup;)I
    .locals 1

    .prologue
    .line 40
    iget v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->indent:I

    return v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 0

    .prologue
    .line 90
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/BookmarksPopup;->expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 0

    .prologue
    .line 78
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/BookmarksPopup;->collapse(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    return-void
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/BookmarksPopup;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 0

    .prologue
    .line 158
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/BookmarksPopup;->goTo(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    return-void
.end method

.method private collapse(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 5
    .param p1, "bi"    # Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .prologue
    .line 79
    iget-object v3, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    .line 80
    .local v0, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getPosition(Ljava/lang/Object;)I

    move-result v3

    add-int/lit8 v2, v3, 0x1

    .line 81
    .local v2, "position":I
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getCount()I

    move-result v3

    if-lt v2, v3, :cond_1

    .line 87
    :cond_0
    const/4 v3, 0x0

    iput-boolean v3, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    .line 88
    return-void

    .line 82
    :cond_1
    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 83
    .local v1, "bi2":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    iget v3, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    iget v4, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    if-le v3, v4, :cond_0

    .line 84
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->remove(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method private expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 14
    .param p1, "bi"    # Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .prologue
    .line 91
    iget-object v10, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v10}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    .line 92
    .local v0, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    iget-object v10, p0, Lcom/cerience/reader/app/BookmarksPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v9

    .line 93
    .local v9, "rs":Lcom/cerience/reader/app/RenderState;
    if-nez p1, :cond_3

    .line 95
    new-instance v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v10

    const v11, 0x7f0400d6

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct {v1, p0, v10, v11, v12}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;II)V

    .line 96
    .local v1, "bi1":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->add(Ljava/lang/Object;)V

    .line 99
    iget-object v10, p0, Lcom/cerience/reader/app/BookmarksPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->getOutline()Ljava/util/Vector;

    move-result-object v7

    .line 100
    .local v7, "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    if-nez v7, :cond_0

    .line 101
    new-instance v7, Ljava/util/Vector;

    .end local v7    # "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 103
    .restart local v7    # "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :cond_0
    new-instance v2, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v10

    const v11, 0x7f0400be

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct {v2, p0, v10, v7, v11}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;Ljava/util/Vector;I)V

    .line 104
    .local v2, "bi2":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->add(Ljava/lang/Object;)V

    .line 107
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    if-eqz v10, :cond_1

    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    if-lez v10, :cond_1

    .line 108
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 110
    :cond_1
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v10

    if-lez v10, :cond_2

    .line 111
    invoke-direct {p0, v2}, Lcom/cerience/reader/app/BookmarksPopup;->expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 148
    .end local v1    # "bi1":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    .end local v2    # "bi2":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    .end local v7    # "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :cond_2
    :goto_0
    return-void

    .line 115
    :cond_3
    iget v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    add-int/lit8 v5, v10, 0x1

    .line 116
    .local v5, "level":I
    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getPosition(Ljava/lang/Object;)I

    move-result v8

    .line 117
    .local v8, "position":I
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    if-eqz v10, :cond_7

    .line 119
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    if-lez v10, :cond_6

    .line 120
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v3

    .local v3, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :goto_1
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-nez v10, :cond_5

    .line 146
    .end local v3    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :cond_4
    :goto_2
    const/4 v10, 0x1

    iput-boolean v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    goto :goto_0

    .line 121
    .restart local v3    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :cond_5
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/pdf/OutlineItem;

    .line 122
    .local v6, "oi":Lcom/cerience/reader/pdf/OutlineItem;
    new-instance v10, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-direct {v10, p0, v6, v5}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/pdf/OutlineItem;I)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v10, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->insert(Ljava/lang/Object;I)V

    goto :goto_1

    .line 125
    .end local v3    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/pdf/OutlineItem;>;"
    .end local v6    # "oi":Lcom/cerience/reader/pdf/OutlineItem;
    :cond_6
    new-instance v10, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v11

    const v12, 0x7f0400f4

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-direct {v10, p0, v11, v12, v5}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;II)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v10, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->insert(Ljava/lang/Object;I)V

    goto :goto_2

    .line 127
    :cond_7
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    if-eqz v10, :cond_9

    .line 129
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    if-eqz v10, :cond_8

    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    if-lez v10, :cond_8

    .line 130
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    if-ge v4, v10, :cond_4

    .line 131
    new-instance v12, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->names:Ljava/util/Vector;

    invoke-virtual {v10, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iget-object v11, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v11, v11, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v11, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    const/4 v13, 0x1

    invoke-direct {v12, p0, v10, v11, v13}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;II)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v12, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->insert(Ljava/lang/Object;I)V

    .line 130
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 134
    .end local v4    # "i":I
    :cond_8
    new-instance v10, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v11

    const v12, 0x7f0400f4

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-direct {v10, p0, v11, v12, v5}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Ljava/lang/String;II)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v10, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->insert(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 138
    :cond_9
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/OutlineItem;->open()V

    .line 139
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/OutlineItem;->getKids()Ljava/util/Vector;

    move-result-object v7

    .line 140
    .restart local v7    # "outline":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/OutlineItem;>;"
    invoke-virtual {v7}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v3

    .restart local v3    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/pdf/OutlineItem;>;"
    :goto_4
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-nez v10, :cond_a

    .line 144
    iget-object v10, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/OutlineItem;->close()V

    goto/16 :goto_2

    .line 141
    :cond_a
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/pdf/OutlineItem;

    .line 142
    .restart local v6    # "oi":Lcom/cerience/reader/pdf/OutlineItem;
    new-instance v10, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-direct {v10, p0, v6, v5}, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;-><init>(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/pdf/OutlineItem;I)V

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v10, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->insert(Ljava/lang/Object;I)V

    goto :goto_4
.end method

.method private goTo(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 12
    .param p1, "bi"    # Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 159
    if-nez p1, :cond_0

    .line 161
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v8

    .line 162
    .local v8, "position":I
    const/4 v0, -0x1

    if-eq v8, v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    .line 164
    .local v6, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    invoke-virtual {v6, v8}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .end local p1    # "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    check-cast p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 167
    .end local v6    # "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    .end local v8    # "position":I
    .restart local p1    # "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    :cond_0
    if-eqz p1, :cond_1

    .line 168
    iget-object v0, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 170
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    iget v2, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->pageNum:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v5, v5}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 200
    :cond_1
    :goto_0
    return-void

    .line 173
    :cond_2
    iget-object v0, p1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/OutlineItem;->getAction()Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v7

    .line 174
    .local v7, "li":Lcom/cerience/reader/pdf/LinkAction;
    if-eqz v7, :cond_1

    .line 177
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/LinkAction;->getKind()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_3

    .line 178
    check-cast v7, Lcom/cerience/reader/pdf/LinkURI;

    .end local v7    # "li":Lcom/cerience/reader/pdf/LinkAction;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/LinkURI;->getURI()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Utils;->verifyURIScheme(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 179
    .local v10, "uri":Ljava/lang/String;
    if-eqz v10, :cond_1

    .line 180
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v10}, Lcom/cerience/reader/app/RenderView;->gotoURI(Ljava/lang/String;)V

    goto :goto_0

    .line 182
    .end local v10    # "uri":Ljava/lang/String;
    .restart local v7    # "li":Lcom/cerience/reader/pdf/LinkAction;
    :cond_3
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/LinkAction;->getKind()I

    move-result v0

    if-ne v0, v5, :cond_4

    .line 183
    new-instance v9, Lcom/cerience/reader/app/LinkTarget;

    check-cast v7, Lcom/cerience/reader/pdf/LinkGoTo;

    .end local v7    # "li":Lcom/cerience/reader/pdf/LinkAction;
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-direct {v9, v7, v0}, Lcom/cerience/reader/app/LinkTarget;-><init>(Lcom/cerience/reader/pdf/LinkGoTo;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 184
    .local v9, "target":Lcom/cerience/reader/app/LinkTarget;
    invoke-virtual {v9}, Lcom/cerience/reader/app/LinkTarget;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 185
    invoke-virtual {v9}, Lcom/cerience/reader/app/LinkTarget;->getPageNum()I

    move-result v1

    .line 186
    .local v1, "pageNum":I
    if-lez v1, :cond_1

    .line 187
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/16 v2, 0xa

    .line 188
    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v9}, Lcom/cerience/reader/app/LinkTarget;->getXScroll()I

    move-result v5

    invoke-virtual {v9}, Lcom/cerience/reader/app/LinkTarget;->getYScroll()I

    move-result v11

    invoke-direct {v3, v5, v11}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    move v5, v4

    .line 187
    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    goto :goto_0

    .line 192
    .end local v1    # "pageNum":I
    .end local v9    # "target":Lcom/cerience/reader/app/LinkTarget;
    .restart local v7    # "li":Lcom/cerience/reader/pdf/LinkAction;
    :cond_4
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/LinkAction;->getKind()I

    move-result v0

    const/4 v2, 0x7

    if-ne v0, v2, :cond_1

    .line 194
    check-cast v7, Lcom/cerience/reader/pdf/LinkUnknown;

    .end local v7    # "li":Lcom/cerience/reader/pdf/LinkAction;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/LinkUnknown;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "JavaScript"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup;->activity:Landroid/app/Activity;

    const v2, 0x7f040055

    invoke-static {v0, v2, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method


# virtual methods
.method public show()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 206
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->listView:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    .line 207
    .local v0, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    invoke-virtual {v0, v5}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 208
    .local v1, "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    iget-boolean v2, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    if-eqz v2, :cond_0

    .line 209
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->collapse(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 210
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->expand(Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 213
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/BookmarksPopup;->getIdealWidth()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/BookmarksPopup;->setWidth(I)V

    .line 214
    invoke-virtual {p0}, Lcom/cerience/reader/app/BookmarksPopup;->getAvailableHeight()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/BookmarksPopup;->setHeight(I)V

    .line 215
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/16 v3, 0x35

    invoke-virtual {p0}, Lcom/cerience/reader/app/BookmarksPopup;->getTopPosition()I

    move-result v4

    invoke-virtual {p0, v2, v3, v5, v4}, Lcom/cerience/reader/app/BookmarksPopup;->showAtLocation(Landroid/view/View;III)V

    .line 216
    return-void
.end method
