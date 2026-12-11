.class Lcom/cerience/reader/app/AccountManager$AddAccountDialog;
.super Landroid/app/AlertDialog;
.source "AccountManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AccountManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddAccountDialog"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AccountManager;


# direct methods
.method protected constructor <init>(Lcom/cerience/reader/app/AccountManager;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V
    .locals 7
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    const/4 v5, 0x0

    .line 303
    iput-object p1, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->this$0:Lcom/cerience/reader/app/AccountManager;

    .line 304
    invoke-direct {p0, p2}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 306
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->setCanceledOnTouchOutside(Z)V

    .line 307
    const v4, 0x7f040058

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->setTitle(I)V

    .line 308
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->setIcon(I)V

    .line 310
    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 311
    .local v3, "res":Landroid/content/res/Resources;
    const/4 v4, -0x2

    const v5, 0x7f0400b4

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 312
    new-instance v6, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$1;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$1;-><init>(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)V

    .line 311
    invoke-virtual {p0, v4, v5, v6}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 318
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 319
    .local v2, "listView":Landroid/widget/ListView;
    const/4 v4, 0x1

    invoke-virtual {p1, v4}, Lcom/cerience/reader/app/AccountManager;->getFileItems(Z)[Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 320
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v0, Lcom/cerience/reader/app/FileAdapter;

    const/4 v4, 0x0

    invoke-direct {v0, p2, v4}, Lcom/cerience/reader/app/FileAdapter;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/ThumbnailManager;)V

    .line 321
    .local v0, "adapter":Lcom/cerience/reader/app/FileAdapter;
    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 322
    const/4 v4, 0x2

    invoke-virtual {v0, v1, v4}, Lcom/cerience/reader/app/FileAdapter;->update([Lcom/cerience/reader/app/FileItem;I)V

    .line 323
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->setView(Landroid/view/View;)V

    .line 325
    new-instance v4, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;

    invoke-direct {v4, p0, v1, p2, p3}, Lcom/cerience/reader/app/AccountManager$AddAccountDialog$2;-><init>(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;[Lcom/cerience/reader/app/FileItem;Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 354
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/AccountManager$AddAccountDialog;)Lcom/cerience/reader/app/AccountManager;
    .locals 1

    .prologue
    .line 301
    iget-object v0, p0, Lcom/cerience/reader/app/AccountManager$AddAccountDialog;->this$0:Lcom/cerience/reader/app/AccountManager;

    return-object v0
.end method
