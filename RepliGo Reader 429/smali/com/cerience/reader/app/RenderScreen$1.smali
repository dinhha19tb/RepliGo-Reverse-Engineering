.class Lcom/cerience/reader/app/RenderScreen$1;
.super Ljava/lang/Object;
.source "RenderScreen.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/RenderScreen;->handleMenu(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderScreen;

.field private final synthetic val$filesFragment:Lcom/cerience/reader/app/FilesFragment;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderScreen;Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderScreen$1;->this$0:Lcom/cerience/reader/app/RenderScreen;

    iput-object p2, p0, Lcom/cerience/reader/app/RenderScreen$1;->val$filesFragment:Lcom/cerience/reader/app/FilesFragment;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 76
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/FileItem;

    .line 77
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 78
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen$1;->val$filesFragment:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v3}, Lcom/cerience/reader/app/FilesFragment;->dismiss()V

    .line 79
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v0

    .line 80
    .local v0, "file":Ljava/io/File;
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen$1;->this$0:Lcom/cerience/reader/app/RenderScreen;

    const-class v6, Lcom/cerience/reader/app/RenderScreen;

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 81
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "fileItem"

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen$1;->this$0:Lcom/cerience/reader/app/RenderScreen;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/app/RenderScreen;->onNewIntent(Landroid/content/Intent;)V

    .line 84
    .end local v0    # "file":Ljava/io/File;
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method
