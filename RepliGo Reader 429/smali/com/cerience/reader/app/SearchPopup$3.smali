.class Lcom/cerience/reader/app/SearchPopup$3;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$3;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x0

    .line 109
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$3;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$3(Lcom/cerience/reader/app/SearchPopup;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$3;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/SearchPopup;->access$4(Lcom/cerience/reader/app/SearchPopup;Z)V

    .line 112
    :cond_0
    return v1
.end method
