.class Lcom/cerience/reader/app/SearchPopup$10;
.super Ljava/lang/Thread;
.source "SearchPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;->startSearching()V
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
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 248
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/SearchPopup$10;)Lcom/cerience/reader/app/SearchPopup;
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 251
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/SearchPopup;->access$7(Lcom/cerience/reader/app/SearchPopup;)I

    move-result v0

    .local v0, "pageNum":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget v2, v2, Lcom/cerience/reader/app/SearchPopup;->totalPages:I

    if-gt v0, v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/SearchPopup;->access$8(Lcom/cerience/reader/app/SearchPopup;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 268
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/app/SearchPopup;->access$14(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/Thread;)V

    .line 269
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/SearchPopup;->access$9(Lcom/cerience/reader/app/SearchPopup;)V

    .line 270
    return-void

    .line 252
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/SearchPopup;->access$9(Lcom/cerience/reader/app/SearchPopup;)V

    .line 254
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v3, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v3}, Lcom/cerience/reader/app/SearchPopup;->access$10(Lcom/cerience/reader/app/SearchPopup;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcom/cerience/reader/app/SearchPopup;->access$11(Lcom/cerience/reader/app/SearchPopup;Ljava/lang/String;I)Ljava/util/Vector;

    move-result-object v1

    .line 255
    .local v1, "pageResults":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/SearchPopup$SearchResult;>;"
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/SearchPopup;->access$8(Lcom/cerience/reader/app/SearchPopup;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 256
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$10;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, v2, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/cerience/reader/app/SearchPopup$10$1;

    invoke-direct {v3, p0, v1}, Lcom/cerience/reader/app/SearchPopup$10$1;-><init>(Lcom/cerience/reader/app/SearchPopup$10;Ljava/util/Vector;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 251
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
