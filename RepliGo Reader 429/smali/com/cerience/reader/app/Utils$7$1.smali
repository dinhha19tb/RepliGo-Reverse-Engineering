.class Lcom/cerience/reader/app/Utils$7$1;
.super Ljava/lang/Object;
.source "Utils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Utils$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Utils$7;

.field private final synthetic val$account:Lcom/cerience/reader/app/Account;

.field private final synthetic val$ctx:Landroid/content/Context;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;

.field private final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Utils$7;Landroid/view/View;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Utils$7$1;->this$1:Lcom/cerience/reader/app/Utils$7;

    iput-object p2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/cerience/reader/app/Utils$7$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iput-object p4, p0, Lcom/cerience/reader/app/Utils$7$1;->val$account:Lcom/cerience/reader/app/Account;

    iput-object p5, p0, Lcom/cerience/reader/app/Utils$7$1;->val$ctx:Landroid/content/Context;

    .line 443
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 446
    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$view:Landroid/view/View;

    const v3, 0x7f07002c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 448
    .local v1, "tv":Landroid/widget/TextView;
    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$account:Lcom/cerience/reader/app/Account;

    if-eqz v2, :cond_0

    .line 450
    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$ctx:Landroid/content/Context;

    const v3, 0x7f0400e9

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 454
    .local v0, "size":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 455
    return-void

    .line 452
    .end local v0    # "size":Ljava/lang/String;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getHumanReadableSize()Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "size":Ljava/lang/String;
    goto :goto_0
.end method
