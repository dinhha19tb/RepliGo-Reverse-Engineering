.class Lcom/cerience/reader/app/HomeScreen$TabsAdapter;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "HomeScreen.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabsAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;,
        Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
    }
.end annotation


# instance fields
.field private final actionBar:Landroid/app/ActionBar;

.field private final context:Landroid/content/Context;

.field private final tabHost:Landroid/widget/TabHost;

.field private final tabs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/cerience/reader/app/HomeScreen;

.field private final viewPager:Landroid/support/v4/view/ViewPager;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/HomeScreen;Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;Landroid/support/v4/view/ViewPager;)V
    .locals 2
    .param p2, "activity"    # Landroid/support/v4/app/FragmentActivity;
    .param p3, "host"    # Landroid/widget/TabHost;
    .param p4, "pager"    # Landroid/support/v4/view/ViewPager;

    .prologue
    .line 289
    iput-object p1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->this$0:Lcom/cerience/reader/app/HomeScreen;

    .line 290
    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    .line 287
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    .line 291
    iput-object p2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->context:Landroid/content/Context;

    .line 293
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_1

    .line 294
    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    .line 299
    :goto_0
    iput-object p3, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    .line 300
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    if-eqz v0, :cond_0

    .line 301
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    new-instance v1, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$1;-><init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 310
    :cond_0
    iput-object p4, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->viewPager:Landroid/support/v4/view/ViewPager;

    .line 311
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 312
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p0}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 313
    return-void

    .line 296
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Landroid/widget/TabHost;
    .locals 1

    .prologue
    .line 285
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Landroid/support/v4/view/ViewPager;
    .locals 1

    .prologue
    .line 286
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->viewPager:Landroid/support/v4/view/ViewPager;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 287
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    return-object v0
.end method


# virtual methods
.method public addTab(Landroid/app/ActionBar$Tab;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 2
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/ActionBar$Tab;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 317
    .local p2, "clss":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;

    invoke-direct {v0, p0, p2, p3}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;-><init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 318
    .local v0, "info":Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
    invoke-virtual {p1, v0}, Landroid/app/ActionBar$Tab;->setTag(Ljava/lang/Object;)Landroid/app/ActionBar$Tab;

    .line 319
    new-instance v1, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$2;-><init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;)V

    invoke-virtual {p1, v1}, Landroid/app/ActionBar$Tab;->setTabListener(Landroid/app/ActionBar$TabListener;)Landroid/app/ActionBar$Tab;

    .line 338
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 339
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v1, p1}, Landroid/app/ActionBar;->addTab(Landroid/app/ActionBar$Tab;)V

    .line 340
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->notifyDataSetChanged()V

    .line 341
    return-void
.end method

.method public addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 3
    .param p1, "tabSpec"    # Landroid/widget/TabHost$TabSpec;
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TabHost$TabSpec;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 345
    .local p2, "clss":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v1, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;

    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->context:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$DummyTabFactory;-><init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    .line 346
    new-instance v0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;

    invoke-direct {v0, p0, p2, p3}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;-><init>(Lcom/cerience/reader/app/HomeScreen$TabsAdapter;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 347
    .local v0, "info":Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 348
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v1, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 349
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->notifyDataSetChanged()V

    .line 350
    return-void
.end method

.method public findTab(I)I
    .locals 5
    .param p1, "fragmentId"    # I

    .prologue
    .line 353
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 364
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 354
    .restart local v0    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;

    .line 355
    .local v1, "info":Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
    if-eqz v1, :cond_2

    .line 356
    invoke-static {v1}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 357
    invoke-static {v1}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "arg_fragment_id"

    .line 358
    const/4 v4, 0x0

    .line 357
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 353
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 369
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 4
    .param p1, "position"    # I

    .prologue
    .line 374
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;

    .line 375
    .local v0, "info":Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->access$1(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;->access$0(Lcom/cerience/reader/app/HomeScreen$TabsAdapter$TabInfo;)Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    return-object v1
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0
    .param p1, "state"    # I

    .prologue
    .line 417
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .prologue
    .line 394
    return-void
.end method

.method public onPageSelected(I)V
    .locals 4
    .param p1, "position"    # I

    .prologue
    .line 398
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v2, v3, :cond_0

    .line 399
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v2, p1}, Landroid/app/ActionBar;->setSelectedNavigationItem(I)V

    .line 412
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->this$0:Lcom/cerience/reader/app/HomeScreen;

    invoke-static {v2}, Lcom/cerience/reader/app/HomeScreen;->access$0(Lcom/cerience/reader/app/HomeScreen;)V

    .line 413
    return-void

    .line 406
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    .line 407
    .local v1, "widget":Landroid/widget/TabWidget;
    invoke-virtual {v1}, Landroid/widget/TabWidget;->getDescendantFocusability()I

    move-result v0

    .line 408
    .local v0, "oldFocusability":I
    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/widget/TabWidget;->setDescendantFocusability(I)V

    .line 409
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, p1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 410
    invoke-virtual {v1, v0}, Landroid/widget/TabWidget;->setDescendantFocusability(I)V

    goto :goto_0
.end method

.method public removeTab(I)V
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 379
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 380
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    if-eqz v0, :cond_0

    .line 381
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->removeTabAt(I)V

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    if-eqz v0, :cond_1

    .line 384
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TabWidget;->removeViewAt(I)V

    .line 386
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->notifyDataSetChanged()V

    .line 387
    return-void
.end method
