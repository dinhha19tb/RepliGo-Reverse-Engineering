.class Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;
.super Landroid/widget/BaseAdapter;
.source "CommentsPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/CommentsPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CommentsAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 213
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 214
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 218
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/CommentsPopup;->access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 223
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 228
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 13
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 235
    if-nez p2, :cond_0

    .line 236
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v8, v8, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f030013

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    .line 239
    .local v7, "view":Landroid/view/View;
    :goto_0
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v8}, Lcom/cerience/reader/app/CommentsPopup;->access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 242
    .local v0, "comment":Lcom/cerience/reader/cpdf/PdfAnnot;
    const v8, 0x7f070021

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 243
    .local v6, "title":Landroid/widget/TextView;
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v8, v8, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    const v9, 0x7f0400d4

    const-string v10, "%1"

    .line 244
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    .line 243
    invoke-static {v8, v9, v10, v11}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    const v8, 0x7f07002a

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 248
    .local v3, "details":Landroid/widget/TextView;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v2

    .line 249
    .local v2, "contents":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1

    .line 250
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    :goto_1
    const v8, 0x7f070027

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 263
    .local v4, "imageView":Landroid/widget/ImageView;
    new-instance v1, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;

    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v9, p0, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v9, v9, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v10

    const/high16 v11, -0x1000000

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v12

    invoke-virtual {v12}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v12

    or-int/2addr v11, v12

    invoke-direct {v1, v8, v9, v10, v11}, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;-><init>(Lcom/cerience/reader/app/CommentsPopup;Landroid/content/Context;II)V

    .line 264
    .local v1, "commentDrawable":Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 266
    return-object v7

    .line 237
    .end local v0    # "comment":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v1    # "commentDrawable":Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;
    .end local v2    # "contents":Ljava/lang/String;
    .end local v3    # "details":Landroid/widget/TextView;
    .end local v4    # "imageView":Landroid/widget/ImageView;
    .end local v6    # "title":Landroid/widget/TextView;
    .end local v7    # "view":Landroid/view/View;
    :cond_0
    move-object v7, p2

    .restart local v7    # "view":Landroid/view/View;
    goto :goto_0

    .line 252
    .restart local v0    # "comment":Lcom/cerience/reader/cpdf/PdfAnnot;
    .restart local v2    # "contents":Ljava/lang/String;
    .restart local v3    # "details":Landroid/widget/TextView;
    .restart local v6    # "title":Landroid/widget/TextView;
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getSubject()Ljava/lang/String;

    move-result-object v5

    .line 253
    .local v5, "subject":Ljava/lang/String;
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2

    .line 254
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 258
    :cond_2
    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method
