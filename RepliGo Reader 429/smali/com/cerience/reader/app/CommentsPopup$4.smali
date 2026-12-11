.class Lcom/cerience/reader/app/CommentsPopup$4;
.super Ljava/lang/Object;
.source "CommentsPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/CommentsPopup;->updateProgress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 174
    iget-object v9, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v9}, Lcom/cerience/reader/app/CommentsPopup;->access$8(Lcom/cerience/reader/app/CommentsPopup;)Ljava/lang/Thread;

    move-result-object v9

    if-eqz v9, :cond_1

    move v1, v7

    .line 175
    .local v1, "loading":Z
    :goto_0
    iget-object v9, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v9}, Lcom/cerience/reader/app/CommentsPopup;->access$8(Lcom/cerience/reader/app/CommentsPopup;)Ljava/lang/Thread;

    move-result-object v9

    if-nez v9, :cond_2

    iget-object v9, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v9}, Lcom/cerience/reader/app/CommentsPopup;->access$2(Lcom/cerience/reader/app/CommentsPopup;)I

    move-result v9

    iget-object v10, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget v10, v10, Lcom/cerience/reader/app/CommentsPopup;->totalPages:I

    if-le v9, v10, :cond_2

    move v0, v7

    .line 176
    .local v0, "completed":Z
    :goto_1
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v8, v8, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 177
    .local v4, "res":Landroid/content/res/Resources;
    if-eqz v1, :cond_3

    .line 179
    const/4 v3, 0x0

    .line 180
    .local v3, "progVis":I
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v8, v8, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    const v9, 0x7f0400e0

    const-string v10, "%1"

    iget-object v11, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v11}, Lcom/cerience/reader/app/CommentsPopup;->access$2(Lcom/cerience/reader/app/CommentsPopup;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v9, v10, v11}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 181
    .local v6, "title":Ljava/lang/String;
    const-string v8, "%2"

    iget-object v9, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget v9, v9, Lcom/cerience/reader/app/CommentsPopup;->totalPages:I

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 189
    :goto_2
    if-nez v1, :cond_0

    if-eqz v0, :cond_7

    .line 190
    :cond_0
    iget-object v8, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v8}, Lcom/cerience/reader/app/CommentsPopup;->access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v2

    .line 191
    .local v2, "numResults":I
    if-nez v2, :cond_5

    .line 192
    const v7, 0x7f0400ca

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 201
    .end local v2    # "numResults":I
    .local v5, "subtitle":Ljava/lang/String;
    :goto_3
    iget-object v7, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v7}, Lcom/cerience/reader/app/CommentsPopup;->access$9(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object v7, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v7}, Lcom/cerience/reader/app/CommentsPopup;->access$10(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object v7, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v7}, Lcom/cerience/reader/app/CommentsPopup;->access$11(Lcom/cerience/reader/app/CommentsPopup;)Landroid/widget/ProgressBar;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 204
    return-void

    .end local v0    # "completed":Z
    .end local v1    # "loading":Z
    .end local v3    # "progVis":I
    .end local v4    # "res":Landroid/content/res/Resources;
    .end local v5    # "subtitle":Ljava/lang/String;
    .end local v6    # "title":Ljava/lang/String;
    :cond_1
    move v1, v8

    .line 174
    goto :goto_0

    .restart local v1    # "loading":Z
    :cond_2
    move v0, v8

    .line 175
    goto :goto_1

    .line 184
    .restart local v0    # "completed":Z
    .restart local v4    # "res":Landroid/content/res/Resources;
    :cond_3
    const/16 v3, 0x8

    .line 185
    .restart local v3    # "progVis":I
    if-eqz v0, :cond_4

    .line 186
    const v8, 0x7f0400df

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .restart local v6    # "title":Ljava/lang/String;
    goto :goto_2

    .line 187
    .end local v6    # "title":Ljava/lang/String;
    :cond_4
    const-string v6, ""

    .restart local v6    # "title":Ljava/lang/String;
    goto :goto_2

    .line 193
    .restart local v2    # "numResults":I
    :cond_5
    if-ne v2, v7, :cond_6

    .line 194
    const v7, 0x7f0400d0

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 195
    .restart local v5    # "subtitle":Ljava/lang/String;
    goto :goto_3

    .line 196
    .end local v5    # "subtitle":Ljava/lang/String;
    :cond_6
    iget-object v7, p0, Lcom/cerience/reader/app/CommentsPopup$4;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v7, v7, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    const v8, 0x7f0400bb

    const-string v9, "%1"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v8, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 198
    .restart local v5    # "subtitle":Ljava/lang/String;
    goto :goto_3

    .line 199
    .end local v2    # "numResults":I
    .end local v5    # "subtitle":Ljava/lang/String;
    :cond_7
    const-string v5, ""

    .restart local v5    # "subtitle":Ljava/lang/String;
    goto :goto_3
.end method
