.class Lcom/cerience/reader/app/Toolbar$5;
.super Ljava/lang/Object;
.source "Toolbar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Toolbar;->hookButton(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Toolbar;

.field private final synthetic val$drawMode:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Toolbar;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Toolbar$5;->this$0:Lcom/cerience/reader/app/Toolbar;

    iput p2, p0, Lcom/cerience/reader/app/Toolbar$5;->val$drawMode:I

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar$5;->this$0:Lcom/cerience/reader/app/Toolbar;

    invoke-static {v0}, Lcom/cerience/reader/app/Toolbar;->access$0(Lcom/cerience/reader/app/Toolbar;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 106
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar$5;->this$0:Lcom/cerience/reader/app/Toolbar;

    invoke-static {v0}, Lcom/cerience/reader/app/Toolbar;->access$0(Lcom/cerience/reader/app/Toolbar;)Lcom/cerience/reader/app/RenderView;

    move-result-object v0

    iget v1, p0, Lcom/cerience/reader/app/Toolbar$5;->val$drawMode:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->setDrawMode(I)V

    .line 107
    return-void
.end method
