.class Lcom/cerience/reader/app/HomeScreen$1;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/HomeScreen;->onItemsChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/HomeScreen;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/HomeScreen;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$1;->this$0:Lcom/cerience/reader/app/HomeScreen;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 191
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$1;->this$0:Lcom/cerience/reader/app/HomeScreen;

    invoke-static {v2}, Lcom/cerience/reader/app/HomeScreen;->access$1(Lcom/cerience/reader/app/HomeScreen;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 197
    return-void

    .line 191
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 192
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/support/v4/app/Fragment;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FilesFragment;

    .line 193
    .local v0, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->isResumed()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 194
    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0
.end method
