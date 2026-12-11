.class Lcom/cerience/reader/app/RenderView$24;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->showAnnotDeleteDialog()V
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
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$24;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 4990
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 4993
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$24;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 4994
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$24;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 4995
    return-void
.end method
