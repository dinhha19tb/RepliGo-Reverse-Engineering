.class Lcom/cerience/reader/app/RenderView$16;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Lcom/cerience/reader/app/NoteDialog$OnNoteChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showNoteDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$16;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 4850
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNoteChange(Ljava/lang/String;)V
    .locals 1
    .param p1, "note"    # Ljava/lang/String;

    .prologue
    .line 4852
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$16;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$34(Lcom/cerience/reader/app/RenderView;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 4853
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$16;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, p1}, Lcom/cerience/reader/app/RenderView;->access$35(Lcom/cerience/reader/app/RenderView;Ljava/lang/String;)V

    .line 4857
    :goto_0
    return-void

    .line 4855
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$16;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/ObjectSelector;->setText(Ljava/lang/String;)V

    goto :goto_0
.end method
