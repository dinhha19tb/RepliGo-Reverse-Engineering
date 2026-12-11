.class Lcom/cerience/reader/app/ActionBarCompat$2;
.super Ljava/lang/Object;
.source "ActionBarCompat.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ActionBarCompat;->loadMenu(Landroid/app/Activity;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ActionBarCompat;

.field private final synthetic val$btn:Landroid/widget/ImageButton;

.field private final synthetic val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ActionBarCompat;Landroid/widget/ImageButton;Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    iput-object p2, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$btn:Landroid/widget/ImageButton;

    iput-object p3, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v5, 0x0

    .line 108
    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarCompat;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v1, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 109
    .local v1, "screenWidth":I
    const/4 v3, 0x2

    new-array v0, v3, [I

    .line 110
    .local v0, "screenLoc":[I
    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$btn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->getLocationOnScreen([I)V

    .line 111
    iget-object v3, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->this$0:Lcom/cerience/reader/app/ActionBarCompat;

    invoke-virtual {v3}, Lcom/cerience/reader/app/ActionBarCompat;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$item:Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    .line 112
    .local v2, "toast":Landroid/widget/Toast;
    const/16 v3, 0x35

    .line 113
    aget v4, v0, v5

    sub-int v4, v1, v4

    iget-object v5, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$btn:Landroid/widget/ImageButton;

    invoke-virtual {v5}, Landroid/widget/ImageButton;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/cerience/reader/app/ActionBarCompat$2;->val$btn:Landroid/widget/ImageButton;

    invoke-virtual {v5}, Landroid/widget/ImageButton;->getHeight()I

    move-result v5

    .line 112
    invoke-virtual {v2, v3, v4, v5}, Landroid/widget/Toast;->setGravity(III)V

    .line 114
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 115
    const/4 v3, 0x1

    return v3
.end method
