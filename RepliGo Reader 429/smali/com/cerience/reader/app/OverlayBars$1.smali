.class Lcom/cerience/reader/app/OverlayBars$1;
.super Ljava/lang/Object;
.source "OverlayBars.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/OverlayBars;->show(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/OverlayBars;

.field private final synthetic val$show:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/OverlayBars;Z)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/OverlayBars$1;->this$0:Lcom/cerience/reader/app/OverlayBars;

    iput-boolean p2, p0, Lcom/cerience/reader/app/OverlayBars$1;->val$show:Z

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/OverlayBars$1;)Lcom/cerience/reader/app/OverlayBars;
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars$1;->this$0:Lcom/cerience/reader/app/OverlayBars;

    return-object v0
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 4
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars$1;->this$0:Lcom/cerience/reader/app/OverlayBars;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/OverlayBars;->access$0(Lcom/cerience/reader/app/OverlayBars;Z)V

    .line 106
    iget-boolean v0, p0, Lcom/cerience/reader/app/OverlayBars$1;->val$show:Z

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars$1;->this$0:Lcom/cerience/reader/app/OverlayBars;

    new-instance v1, Lcom/cerience/reader/app/OverlayBars$1$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/OverlayBars$1$1;-><init>(Lcom/cerience/reader/app/OverlayBars$1;)V

    .line 117
    const-wide/16 v2, 0x64

    .line 109
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/OverlayBars;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 119
    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 123
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 127
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars$1;->this$0:Lcom/cerience/reader/app/OverlayBars;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/OverlayBars;->access$0(Lcom/cerience/reader/app/OverlayBars;Z)V

    .line 128
    return-void
.end method
