.class Lcom/cerience/reader/app/Toolbar$7;
.super Ljava/lang/Object;
.source "Toolbar.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Toolbar;->show(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Toolbar;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Toolbar;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Toolbar$7;->this$0:Lcom/cerience/reader/app/Toolbar;

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 139
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar$7;->this$0:Lcom/cerience/reader/app/Toolbar;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Toolbar;->access$2(Lcom/cerience/reader/app/Toolbar;Z)V

    .line 140
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 144
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar$7;->this$0:Lcom/cerience/reader/app/Toolbar;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Toolbar;->access$2(Lcom/cerience/reader/app/Toolbar;Z)V

    .line 149
    return-void
.end method
