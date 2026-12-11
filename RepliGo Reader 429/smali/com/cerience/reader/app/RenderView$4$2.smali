.class Lcom/cerience/reader/app/RenderView$4$2;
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
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$4$2;->this$1:Lcom/cerience/reader/app/RenderView$4;

    iput-boolean p2, p0, Lcom/cerience/reader/app/RenderView$4$2;->val$exit:Z

    .line 908
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 913
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$4$2;->this$1:Lcom/cerience/reader/app/RenderView$4;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView$4;->access$0(Lcom/cerience/reader/app/RenderView$4;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/cerience/reader/app/RenderView$4$2;->val$exit:Z

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->closeDoc(Z)V

    .line 914
    return-void
.end method
