.class Lcom/cerience/reader/app/SearchPopup$SearchResultView;
.super Landroid/widget/LinearLayout;
.source "SearchPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/SearchPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchResultView"
.end annotation


# instance fields
.field private descView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;

.field private titleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/SearchPopup;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 4
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "desc"    # Ljava/lang/String;
    .param p5, "start"    # I
    .param p6, "end"    # I

    .prologue
    const/4 v3, -0x1

    const/4 v2, -0x2

    .line 451
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 452
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 454
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->setOrientation(I)V

    .line 456
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    .line 457
    invoke-virtual {p0, p3}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->setTitle(Ljava/lang/String;)V

    .line 458
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->descView:Landroid/widget/TextView;

    .line 461
    invoke-virtual {p0, p4, p5, p6}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->setDesc(Ljava/lang/String;II)V

    .line 462
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->descView:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    return-void
.end method


# virtual methods
.method public setDesc(Ljava/lang/String;II)V
    .locals 5
    .param p1, "desc"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I

    .prologue
    const/16 v4, 0x21

    .line 472
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->descView:Landroid/widget/TextView;

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 473
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->descView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, v2, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060013

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->descView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    .line 475
    .local v0, "sp":Landroid/text/Spannable;
    new-instance v1, Landroid/text/style/StyleSpan;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-interface {v0, v1, p2, p3, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 476
    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, v2, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f06000f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-interface {v0, v1, p2, p3, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 477
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 3
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 466
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v1, v1, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06000e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 468
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$SearchResultView;->titleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    return-void
.end method
