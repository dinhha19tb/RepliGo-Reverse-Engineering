.class Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1$1;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1$1;->this$2:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;

    .line 1229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 1231
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1$1;->this$2:Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;->access$0(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;)Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->access$1(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)Lcom/cerience/reader/app/FilesFragment;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/FilesFragment;->access$6(Lcom/cerience/reader/app/FilesFragment;)V

    .line 1232
    const/4 v0, 0x1

    return v0
.end method
