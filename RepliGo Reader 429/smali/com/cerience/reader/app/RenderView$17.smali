.class Lcom/cerience/reader/app/RenderView$17;
.super Ljava/lang/Object;
.source "RenderView.java"

# interfaces
.implements Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderView;->setDrawMode(I)V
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
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$17;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 4888
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelected(Lcom/cerience/reader/app/ObjectSelector;)V
    .locals 4
    .param p1, "selector"    # Lcom/cerience/reader/app/ObjectSelector;

    .prologue
    .line 4891
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$17;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$17;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$36(Lcom/cerience/reader/app/RenderView;)Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f040085

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/RenderView;->addAnnotation(ILjava/lang/String;)V

    .line 4892
    return-void
.end method
