.class Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Landroid/app/ActionBar$TabListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/app/ActionBar$Tab;Ljava/lang/Class;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    .line 319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabReselected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .locals 0
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 336
    return-void
.end method

.method public onTabSelected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .locals 3
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 326
    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 327
    .local v1, "tag":Ljava/lang/Object;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-static {v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->access$2(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 332
    return-void

    .line 328
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-static {v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->access$2(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_1

    .line 329
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;->this$1:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-static {v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->access$1(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Landroid/support/v4/view/ViewPager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 327
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public onTabUnselected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .locals 0
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 322
    return-void
.end method
