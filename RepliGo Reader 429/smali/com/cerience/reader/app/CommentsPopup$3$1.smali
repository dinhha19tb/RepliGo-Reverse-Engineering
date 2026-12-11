.class Lcom/cerience/reader/app/CommentsPopup$3$1;
.super Ljava/lang/Object;
.source "CommentsPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/CommentsPopup$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/CommentsPopup$3;

.field private final synthetic val$pageResults:Ljava/util/Vector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup$3;Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->this$1:Lcom/cerience/reader/app/CommentsPopup$3;

    iput-object p2, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->val$pageResults:Ljava/util/Vector;

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 136
    iget-object v1, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->val$pageResults:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 137
    iget-object v1, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->val$pageResults:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 141
    iget-object v1, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->this$1:Lcom/cerience/reader/app/CommentsPopup$3;

    invoke-static {v1}, Lcom/cerience/reader/app/CommentsPopup$3;->access$0(Lcom/cerience/reader/app/CommentsPopup$3;)Lcom/cerience/reader/app/CommentsPopup;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/CommentsPopup;->access$5(Lcom/cerience/reader/app/CommentsPopup;)Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/CommentsPopup$CommentsAdapter;->notifyDataSetChanged()V

    .line 143
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->this$1:Lcom/cerience/reader/app/CommentsPopup$3;

    invoke-static {v1}, Lcom/cerience/reader/app/CommentsPopup$3;->access$0(Lcom/cerience/reader/app/CommentsPopup$3;)Lcom/cerience/reader/app/CommentsPopup;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/CommentsPopup;->access$2(Lcom/cerience/reader/app/CommentsPopup;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/app/CommentsPopup;->access$6(Lcom/cerience/reader/app/CommentsPopup;I)V

    .line 144
    return-void

    .line 137
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 138
    .local v0, "a":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v2

    if-nez v2, :cond_0

    .line 139
    iget-object v2, p0, Lcom/cerience/reader/app/CommentsPopup$3$1;->this$1:Lcom/cerience/reader/app/CommentsPopup$3;

    invoke-static {v2}, Lcom/cerience/reader/app/CommentsPopup$3;->access$0(Lcom/cerience/reader/app/CommentsPopup$3;)Lcom/cerience/reader/app/CommentsPopup;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/CommentsPopup;->access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
