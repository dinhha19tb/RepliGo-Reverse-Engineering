.class Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;->this$1:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;

    .line 1224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;)Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;
    .locals 1

    .prologue
    .line 1224
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;->this$1:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1227
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;->this$1:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;

    invoke-static {v1}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->access$1(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)Lcom/cerience/reader/app/FilesFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1228
    .local v0, "popup":Landroid/widget/PopupMenu;
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    const v2, 0x7f0a0006

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 1229
    new-instance v1, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1$1;-><init>(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 1236
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 1237
    return-void
.end method
