.class Lcom/cerience/reader/app/RenderView$4$1;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView$4;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/RenderView$4;

.field private final synthetic val$exit:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView$4;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$4$1;->this$1:Lcom/cerience/reader/app/RenderView$4;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderView$4$1;->val$exit:Z

    .line 903
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 905
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$4$1;->this$1:Lcom/cerience/reader/app/RenderView$4;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView$4;->access$0(Lcom/cerience/reader/app/RenderView$4;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$29(Lcom/cerience/reader/app/RenderView;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/RenderScreen;

    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/cerience/reader/app/RenderView$4$1;->val$exit:Z

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderScreen;->showSaveAs(ZZ)V

    .line 906
    return-void
.end method
