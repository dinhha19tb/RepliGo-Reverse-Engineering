.class Lcom/cerience/reader/app/Utils$7;
.super Ljava/lang/Object;
.source "Utils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Utils;->showFileDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$account:Lcom/cerience/reader/app/Account;

.field private final synthetic val$ctx:Landroid/content/Context;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;

.field private final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Utils$7;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/cerience/reader/app/Utils$7;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/cerience/reader/app/Utils$7;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iput-object p4, p0, Lcom/cerience/reader/app/Utils$7;->val$account:Lcom/cerience/reader/app/Account;

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    .line 443
    iget-object v0, p0, Lcom/cerience/reader/app/Utils$7;->val$ctx:Landroid/content/Context;

    move-object v6, v0

    check-cast v6, Landroid/app/Activity;

    new-instance v0, Lcom/cerience/reader/app/Utils$7$1;

    iget-object v2, p0, Lcom/cerience/reader/app/Utils$7;->val$view:Landroid/view/View;

    iget-object v3, p0, Lcom/cerience/reader/app/Utils$7;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    iget-object v4, p0, Lcom/cerience/reader/app/Utils$7;->val$account:Lcom/cerience/reader/app/Account;

    iget-object v5, p0, Lcom/cerience/reader/app/Utils$7;->val$ctx:Landroid/content/Context;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/Utils$7$1;-><init>(Lcom/cerience/reader/app/Utils$7;Landroid/view/View;Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;Landroid/content/Context;)V

    invoke-virtual {v6, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 457
    return-void
.end method
