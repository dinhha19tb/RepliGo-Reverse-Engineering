.class Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;
.super Landroid/widget/BaseAdapter;
.source "SearchPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SearchPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchResultAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 404
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 405
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 409
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 414
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 419
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 425
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v1}, Lcom/cerience/reader/app/SearchPopup;->access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/app/SearchPopup$SearchResult;

    .line 426
    .local v7, "sr":Lcom/cerience/reader/app/SearchPopup$SearchResult;
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    const v2, 0x7f0400d4

    const-string v8, "%1"

    invoke-virtual {v7}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getPageNum()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v2, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 427
    .local v3, "title":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getText()Ljava/lang/String;

    move-result-object v4

    .line 428
    .local v4, "desc":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getOffset()I

    move-result v5

    .line 429
    .local v5, "start":I
    invoke-virtual {v7}, Lcom/cerience/reader/app/SearchPopup$SearchResult;->getKeyword()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int v6, v5, v1

    .line 430
    .local v6, "end":I
    if-nez p2, :cond_0

    .line 431
    new-instance v0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;

    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, v2, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;-><init>(Lcom/cerience/reader/app/SearchPopup;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V

    .line 438
    .local v0, "srv":Lcom/cerience/reader/app/SearchPopup$SearchResultView;
    :goto_0
    return-object v0

    .end local v0    # "srv":Lcom/cerience/reader/app/SearchPopup$SearchResultView;
    :cond_0
    move-object v0, p2

    .line 433
    check-cast v0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;

    .line 434
    .restart local v0    # "srv":Lcom/cerience/reader/app/SearchPopup$SearchResultView;
    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->setTitle(Ljava/lang/String;)V

    .line 435
    invoke-virtual {v0, v4, v5, v6}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->setDesc(Ljava/lang/String;II)V

    goto :goto_0
.end method
