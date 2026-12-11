.class Lcom/cerience/reader/app/SearchPopup$11;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;->updateProgress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 296
    iget-object v8, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v8}, Lcom/cerience/reader/app/SearchPopup;->access$15(Lcom/cerience/reader/app/SearchPopup;)Ljava/lang/Thread;

    move-result-object v8

    if-eqz v8, :cond_1

    move v3, v6

    .line 297
    .local v3, "searching":Z
    :goto_0
    iget-object v8, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v8}, Lcom/cerience/reader/app/SearchPopup;->access$15(Lcom/cerience/reader/app/SearchPopup;)Ljava/lang/Thread;

    move-result-object v8

    if-nez v8, :cond_2

    iget-object v8, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v8}, Lcom/cerience/reader/app/SearchPopup;->access$7(Lcom/cerience/reader/app/SearchPopup;)I

    move-result v8

    iget-object v9, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget v9, v9, Lcom/cerience/reader/app/SearchPopup;->totalPages:I

    if-le v8, v9, :cond_2

    move v0, v6

    .line 298
    .local v0, "completed":Z
    :goto_1
    if-eqz v3, :cond_3

    .line 300
    const/4 v2, 0x0

    .line 301
    .local v2, "progVis":I
    iget-object v7, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v7, v7, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    const v8, 0x7f0400e2

    const-string v9, "%1"

    iget-object v10, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v10}, Lcom/cerience/reader/app/SearchPopup;->access$7(Lcom/cerience/reader/app/SearchPopup;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v8, v9, v10}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 302
    .local v5, "title":Ljava/lang/String;
    const-string v7, "%2"

    iget-object v8, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget v8, v8, Lcom/cerience/reader/app/SearchPopup;->totalPages:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v7, v8}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 310
    :goto_2
    if-nez v3, :cond_0

    if-eqz v0, :cond_7

    .line 311
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v7}, Lcom/cerience/reader/app/SearchPopup;->access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v1

    .line 312
    .local v1, "numResults":I
    if-nez v1, :cond_5

    .line 313
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v6, v6, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0400cb

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 322
    .end local v1    # "numResults":I
    .local v4, "subtitle":Ljava/lang/String;
    :goto_3
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v6}, Lcom/cerience/reader/app/SearchPopup;->access$16(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v6}, Lcom/cerience/reader/app/SearchPopup;->access$17(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 324
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v6}, Lcom/cerience/reader/app/SearchPopup;->access$18(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/ProgressBar;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 325
    return-void

    .end local v0    # "completed":Z
    .end local v2    # "progVis":I
    .end local v3    # "searching":Z
    .end local v4    # "subtitle":Ljava/lang/String;
    .end local v5    # "title":Ljava/lang/String;
    :cond_1
    move v3, v7

    .line 296
    goto :goto_0

    .restart local v3    # "searching":Z
    :cond_2
    move v0, v7

    .line 297
    goto :goto_1

    .line 305
    .restart local v0    # "completed":Z
    :cond_3
    const/16 v2, 0x8

    .line 306
    .restart local v2    # "progVis":I
    if-eqz v0, :cond_4

    .line 307
    iget-object v7, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v7, v7, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0400e1

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .restart local v5    # "title":Ljava/lang/String;
    goto :goto_2

    .line 308
    .end local v5    # "title":Ljava/lang/String;
    :cond_4
    const-string v5, ""

    .restart local v5    # "title":Ljava/lang/String;
    goto :goto_2

    .line 314
    .restart local v1    # "numResults":I
    :cond_5
    if-ne v1, v6, :cond_6

    .line 315
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v6, v6, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0400d1

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 316
    .restart local v4    # "subtitle":Ljava/lang/String;
    goto :goto_3

    .line 317
    .end local v4    # "subtitle":Ljava/lang/String;
    :cond_6
    iget-object v6, p0, Lcom/cerience/reader/app/SearchPopup$11;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v6, v6, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    const v7, 0x7f0400c6

    const-string v8, "%1"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v7, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 319
    .restart local v4    # "subtitle":Ljava/lang/String;
    goto :goto_3

    .line 320
    .end local v1    # "numResults":I
    .end local v4    # "subtitle":Ljava/lang/String;
    :cond_7
    const-string v4, ""

    .restart local v4    # "subtitle":Ljava/lang/String;
    goto :goto_3
.end method
