.class Lcom/cerience/reader/app/SearchPopup$1;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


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
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$1;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss()V
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$1;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$1(Lcom/cerience/reader/app/SearchPopup;)V

    .line 83
    return-void
.end method
