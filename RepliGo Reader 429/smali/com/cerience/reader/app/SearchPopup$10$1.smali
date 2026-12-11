.class Lcom/cerience/reader/app/SearchPopup$10$1;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/SearchPopup$10;

.field private final synthetic val$pageResults:Ljava/util/Vector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup$10;Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->this$1:Lcom/cerience/reader/app/SearchPopup$10;

    iput-object p2, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->val$pageResults:Ljava/util/Vector;

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 259
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->val$pageResults:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->this$1:Lcom/cerience/reader/app/SearchPopup$10;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup$10;->access$0(Lcom/cerience/reader/app/SearchPopup$10;)Lcom/cerience/reader/app/SearchPopup;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->val$pageResults:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    .line 261
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->this$1:Lcom/cerience/reader/app/SearchPopup$10;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup$10;->access$0(Lcom/cerience/reader/app/SearchPopup$10;)Lcom/cerience/reader/app/SearchPopup;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$12(Lcom/cerience/reader/app/SearchPopup;)Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/SearchPopup$SearchResultAdapter;->notifyDataSetChanged()V

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$10$1;->this$1:Lcom/cerience/reader/app/SearchPopup$10;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup$10;->access$0(Lcom/cerience/reader/app/SearchPopup$10;)Lcom/cerience/reader/app/SearchPopup;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$7(Lcom/cerience/reader/app/SearchPopup;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->access$13(Lcom/cerience/reader/app/SearchPopup;I)V

    .line 264
    return-void
.end method
