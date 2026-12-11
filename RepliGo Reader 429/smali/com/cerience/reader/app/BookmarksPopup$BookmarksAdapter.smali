.class public Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
.super Landroid/widget/ArrayAdapter;
.source "BookmarksPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/BookmarksPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BookmarksAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;",
        ">;"
    }
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field final synthetic this$0:Lcom/cerience/reader/app/BookmarksPopup;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/BookmarksPopup;Landroid/content/Context;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 225
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    .line 226
    const v0, 0x7f030010

    invoke-direct {p0, p2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 228
    iput-object p2, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->ctx:Landroid/content/Context;

    .line 229
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;)Lcom/cerience/reader/app/BookmarksPopup;
    .locals 1

    .prologue
    .line 221
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    return-object v0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v4, 0x4

    const/4 v8, 0x0

    const/4 v5, 0x0

    .line 234
    if-nez p2, :cond_1

    .line 235
    iget-object v6, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->ctx:Landroid/content/Context;

    invoke-static {v6}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    const v7, 0x7f030010

    invoke-virtual {v6, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 238
    .local v3, "view":Landroid/view/View;
    :goto_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 240
    .local v0, "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    const v6, 0x7f070027

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 241
    .local v1, "icon":Landroid/widget/ImageView;
    iget-boolean v6, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    if-eqz v6, :cond_2

    .line 242
    const v4, 0x7f020042

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 243
    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 257
    :goto_1
    iget v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    iget-object v6, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-static {v6}, Lcom/cerience/reader/app/BookmarksPopup;->access$0(Lcom/cerience/reader/app/BookmarksPopup;)I

    move-result v6

    mul-int/2addr v4, v6

    invoke-virtual {v1, v4, v5, v5, v5}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 259
    new-instance v4, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;

    invoke-direct {v4, p0, v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;-><init>(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    const v4, 0x7f070028

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 277
    .local v2, "name":Landroid/widget/TextView;
    invoke-virtual {v2, v8, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 278
    iget-object v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    if-eqz v4, :cond_7

    .line 280
    iget-object v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    iget v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    if-lez v4, :cond_0

    iget v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->pageNum:I

    if-nez v4, :cond_0

    .line 282
    const/4 v4, 0x2

    invoke-virtual {v2, v8, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 289
    :cond_0
    :goto_2
    return-object v3

    .line 236
    .end local v0    # "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    .end local v1    # "icon":Landroid/widget/ImageView;
    .end local v2    # "name":Landroid/widget/TextView;
    .end local v3    # "view":Landroid/view/View;
    :cond_1
    move-object v3, p2

    .restart local v3    # "view":Landroid/view/View;
    goto :goto_0

    .line 245
    .restart local v0    # "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    .restart local v1    # "icon":Landroid/widget/ImageView;
    :cond_2
    const v6, 0x7f020044

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 246
    iget-object v6, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    if-eqz v6, :cond_3

    .line 248
    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 249
    :cond_3
    iget-object v6, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    if-eqz v6, :cond_5

    .line 251
    iget v6, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->level:I

    if-nez v6, :cond_4

    move v4, v5

    :cond_4
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 254
    :cond_5
    iget-object v6, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/OutlineItem;->hasKids()Z

    move-result v6

    if-eqz v6, :cond_6

    move v4, v5

    :cond_6
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 284
    .restart local v2    # "name":Landroid/widget/TextView;
    :cond_7
    iget-object v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    if-eqz v4, :cond_0

    .line 286
    iget-object v4, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/OutlineItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2
.end method
