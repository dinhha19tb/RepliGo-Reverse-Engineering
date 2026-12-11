.class Lcom/cerience/reader/app/ActionBarCompat$6;
.super Ljava/lang/Object;
.source "ActionBarCompat.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ActionBarCompat;->show(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ActionBarCompat;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarCompat;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$6;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 247
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat$6;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/ActionBarCompat;->access$2(Lcom/cerience/reader/app/ActionBarCompat;Landroid/view/animation/AlphaAnimation;)V

    .line 248
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 252
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 256
    return-void
.end method
