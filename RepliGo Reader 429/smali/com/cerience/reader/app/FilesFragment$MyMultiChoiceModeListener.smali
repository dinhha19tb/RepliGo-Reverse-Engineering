.class Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$MultiChoiceModeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FilesFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyMultiChoiceModeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 1177
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)V
    .locals 0

    .prologue
    .line 1177
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)Lcom/cerience/reader/app/FilesFragment;
    .locals 1

    .prologue
    .line 1177
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    return-object v0
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 7
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 1181
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    .line 1207
    :goto_0
    const/4 v4, 0x1

    return v4

    .line 1183
    :pswitch_0
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$0(Lcom/cerience/reader/app/FilesFragment;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/app/RecentDocuments;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 1184
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0

    .line 1187
    :pswitch_1
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$0(Lcom/cerience/reader/app/FilesFragment;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/app/FilesFragment;->access$1(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 1190
    :pswitch_2
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v4}, Lcom/cerience/reader/app/FilesFragment;->access$2(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 1191
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1192
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v4}, Lcom/cerience/reader/app/FilesFragment;->access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v4

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 1193
    .local v0, "account":Lcom/cerience/reader/app/Account;
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/cerience/reader/app/Utils;->showAccountDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/Account;)V

    goto :goto_0

    .line 1195
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/cerience/reader/app/Utils;->showFileDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 1199
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :pswitch_3
    new-instance v3, Lcom/cerience/reader/app/RenameDialog;

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v6}, Lcom/cerience/reader/app/FilesFragment;->access$2(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/FileItem;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/cerience/reader/app/RenameDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/OperationListener;Lcom/cerience/reader/app/FileItem;)V

    .line 1200
    .local v3, "renameDlg":Lcom/cerience/reader/app/RenameDialog;
    invoke-virtual {v3}, Lcom/cerience/reader/app/RenameDialog;->show()V

    goto :goto_0

    .line 1203
    .end local v3    # "renameDlg":Lcom/cerience/reader/app/RenameDialog;
    :pswitch_4
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v4}, Lcom/cerience/reader/app/FilesFragment;->access$4(Lcom/cerience/reader/app/FilesFragment;)Landroid/content/Intent;

    move-result-object v2

    .line 1204
    .local v2, "intent":Landroid/content/Intent;
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v5}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1181
    :pswitch_data_0
    .packed-switch 0x7f07006f
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 8
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v5, 0x1

    const/4 v2, -0x2

    .line 1212
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v0, p1}, Lcom/cerience/reader/app/FilesFragment;->access$5(Lcom/cerience/reader/app/FilesFragment;Landroid/view/ActionMode;)V

    .line 1214
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0a0001

    invoke-virtual {v0, v1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 1218
    new-instance v7, Landroid/widget/Spinner;

    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 1219
    .local v7, "spinner":Landroid/widget/Spinner;
    new-instance v6, Landroid/widget/Button;

    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1220
    .local v6, "btn":Landroid/widget/Button;
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1222
    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1220
    invoke-virtual {v6, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1223
    invoke-virtual {v7}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1224
    new-instance v0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener$1;-><init>(Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1239
    invoke-virtual {p1, v6}, Landroid/view/ActionMode;->setCustomView(Landroid/view/View;)V

    .line 1253
    const/4 v2, -0x1

    const-wide/16 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->onItemCheckedStateChanged(Landroid/view/ActionMode;IJZ)V

    .line 1255
    return v5
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 2
    .param p1, "mode"    # Landroid/view/ActionMode;

    .prologue
    .line 1260
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/FilesFragment;->access$5(Lcom/cerience/reader/app/FilesFragment;Landroid/view/ActionMode;)V

    .line 1261
    return-void
.end method

.method public onItemCheckedStateChanged(Landroid/view/ActionMode;IJZ)V
    .locals 4
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "position"    # I
    .param p3, "id"    # J
    .param p5, "checked"    # Z

    .prologue
    const/4 v3, 0x0

    .line 1271
    if-eqz p5, :cond_0

    if-nez p2, :cond_0

    .line 1272
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v2}, Lcom/cerience/reader/app/FilesFragment;->access$7(Lcom/cerience/reader/app/FilesFragment;)Landroid/widget/AbsListView;

    move-result-object v1

    .line 1273
    .local v1, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FileItem;

    .line 1274
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1275
    invoke-virtual {v1, v3, v3}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 1278
    .end local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v1    # "fileView":Landroid/widget/AbsListView;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v2}, Lcom/cerience/reader/app/FilesFragment;->access$8(Lcom/cerience/reader/app/FilesFragment;)V

    .line 1279
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 1
    .param p1, "mode"    # Landroid/view/ActionMode;
    .param p2, "menu"    # Landroid/view/Menu;

    .prologue
    .line 1265
    const/4 v0, 0x0

    return v0
.end method
