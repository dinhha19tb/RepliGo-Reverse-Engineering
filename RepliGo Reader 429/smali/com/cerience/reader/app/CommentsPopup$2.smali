.class Lcom/cerience/reader/app/CommentsPopup$2;
.super Ljava/lang/Object;
.source "CommentsPopup.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/CommentsPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$2;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$2;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/CommentsPopup;->access$1(Lcom/cerience/reader/app/CommentsPopup;)V

    .line 92
    return-void
.end method
