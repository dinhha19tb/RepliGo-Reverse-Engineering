.class public Lcom/cerience/reader/app/HomeScreen;
.super Landroid/support/v4/app/FragmentActivity;
.source "HomeScreen.java"

# interfaces
.implements Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/HomeScreen$TabsAdapter;
    }
.end annotation


# static fields
.field private static final PERMISSIONS_GRANTED_KEY:Ljava/lang/String; = "permissions_granted"

.field private static final PREFS_NAME:Ljava/lang/String; = "MyPrefs"


# instance fields
.field private actionBar:Landroid/app/ActionBar;

.field private fragList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/support/v4/app/Fragment;",
            ">;>;"
        }
    .end annotation
.end field

.field private tabHost:Landroid/widget/TabHost;

.field private tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

.field private viewPager:Landroid/support/v4/view/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    .line 34
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/HomeScreen;)V
    .locals 0

    .prologue
    .line 228
    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->finishActionMode()V

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/HomeScreen;)Ljava/util/ArrayList;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    return-object v0
.end method

.method private arePermissionsGranted()Z
    .locals 4

    const-string v3, "modded by bond83"

    .prologue
    const/4 v2, 0x0

    .line 207
    const-string v0, "MyPrefs"

    invoke-virtual {p0, v0, v2}, Lcom/cerience/reader/app/HomeScreen;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 208
    const-string v1, "permissions_granted"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static checkOut(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 8

    const-string v7, "modded by bond83"

    .prologue
    const/4 v1, 0x0

    .line 179
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    .line 180
    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 181
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    .line 185
    :goto_0
    array-length v4, v2

    if-lt v0, v4, :cond_1

    .line 188
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 189
    array-length v1, v0

    if-lez v1, :cond_0

    .line 190
    const/16 v1, 0x65

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void

    .line 182
    :cond_1
    aget-object v4, v2, v0

    .line 183
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "android.permission."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 184
    invoke-virtual {p0, v4}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_2

    .line 185
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private findFragment(I)Lcom/cerience/reader/app/FilesFragment;
    .locals 6
    .param p1, "fragmentId"    # I

    .prologue
    .line 215
    iget-object v4, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 225
    const/4 v1, 0x0

    :goto_0
    return-object v1

    .line 215
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 216
    .local v3, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/support/v4/app/Fragment;>;"
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/FilesFragment;

    .line 217
    .local v1, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v1, :cond_0

    .line 218
    invoke-virtual {v1}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 219
    .local v0, "args":Landroid/os/Bundle;
    const-string v5, "arg_fragment_id"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 220
    .local v2, "id":I
    if-ne v2, p1, :cond_0

    goto :goto_0
.end method

.method private finishActionMode()V
    .locals 4

    .prologue
    .line 229
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 235
    return-void

    .line 229
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 230
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/support/v4/app/Fragment;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FilesFragment;

    .line 231
    .local v0, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->isResumed()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 232
    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->finishActionMode()V

    goto :goto_0
.end method

.method private getActiveFragment()Lcom/cerience/reader/app/FilesFragment;
    .locals 6

    .prologue
    .line 239
    iget-object v4, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 255
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return-object v1

    .line 239
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 240
    .local v3, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/support/v4/app/Fragment;>;"
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/FilesFragment;

    .line 241
    .local v1, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v1, :cond_0

    .line 242
    invoke-virtual {v1}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 243
    .local v0, "args":Landroid/os/Bundle;
    if-eqz v0, :cond_0

    .line 244
    const-string v5, "arg_fragment_id"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 245
    .local v2, "id":I
    const/4 v5, 0x1

    if-ne v2, v5, :cond_3

    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->isRecentTabActive()Z

    move-result v5

    if-nez v5, :cond_1

    .line 247
    :cond_3
    const/4 v5, 0x2

    if-ne v2, v5, :cond_4

    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->isDeviceTabActive()Z

    move-result v5

    if-nez v5, :cond_1

    .line 249
    :cond_4
    const/4 v5, 0x3

    if-ne v2, v5, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->isCloudTabActive()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0
.end method

.method private isCloudTabActive()Z
    .locals 3

    .prologue
    .line 259
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->findTab(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isDeviceTabActive()Z
    .locals 3

    .prologue
    .line 263
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->findTab(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isRecentTabActive()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 267
    iget-object v1, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->findTab(I)I

    move-result v2

    if-ne v1, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private mCheckPerm()V
    .locals 2

    const-string v1, "modded by bond83"

    .prologue
    .line 169
    const-string v0, "READ_EXTERNAL_STORAGE;WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Lcom/cerience/reader/app/HomeScreen;->checkOut(Landroid/app/Activity;Ljava/lang/String;)V

    .line 170
    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->arePermissionsGranted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    const-string v0, "READ_EXTERNAL_STORAGE;WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Lcom/cerience/reader/app/HomeScreen;->checkOut(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private savePermissionsStatus(Z)V
    .locals 3

    const-string v2, "modded by bond83"

    .prologue
    .line 200
    const-string v0, "MyPrefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/HomeScreen;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 201
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 202
    const-string v1, "permissions_granted"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 203
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    .line 44
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 45
    const/16 v2, 0x2711

    if-ne p1, v2, :cond_3

    .line 46
    const/4 v2, -0x1

    if-ne p2, v2, :cond_1

    if-eqz p3, :cond_1

    .line 47
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/HomeScreen;->findFragment(I)Lcom/cerience/reader/app/FilesFragment;

    move-result-object v1

    .line 48
    .local v1, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v1, :cond_0

    .line 49
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    invoke-virtual {v2, p0, p3, v1}, Lcom/cerience/reader/app/AccountManager;->resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V

    .line 63
    .end local v1    # "fragment":Lcom/cerience/reader/app/FilesFragment;
    :cond_0
    :goto_0
    return-void

    .line 52
    :cond_1
    const/4 v2, 0x1

    if-ne p2, v2, :cond_2

    if-eqz p3, :cond_2

    .line 53
    const-string v2, "error"

    invoke-virtual {p3, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 54
    .local v0, "error":I
    if-eqz v0, :cond_2

    .line 55
    invoke-static {p0, v0, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 58
    .end local v0    # "error":I
    :cond_2
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/AccountManager;->finishAuthentication(Lcom/cerience/reader/app/Account;)V

    goto :goto_0

    .line 60
    :cond_3
    const/16 v2, 0x2712

    if-ne p1, v2, :cond_0

    .line 61
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->onItemsChanged()V

    goto :goto_0
.end method

.method public onAttachFragment(Landroid/support/v4/app/Fragment;)V
    .locals 2
    .param p1, "fragment"    # Landroid/support/v4/app/Fragment;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    instance-of v0, p1, Lcom/cerience/reader/app/FilesFragment;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 72
    check-cast v0, Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/FilesFragment;->setOnViewChangedListener(Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;)V

    .line 75
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onAttachFragment(Landroid/support/v4/app/Fragment;)V

    .line 76
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 80
    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->getActiveFragment()Lcom/cerience/reader/app/FilesFragment;

    move-result-object v0

    .line 81
    .local v0, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->navigateUp()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 85
    :goto_0
    return-void

    .line 84
    :cond_0
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onBackPressed()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 10
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const v9, 0x7f04012c

    const v8, 0x7f04012b

    const/4 v5, 0x1

    const/4 v7, 0x2

    const/4 v6, 0x3

    .line 90
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/cerience/reader/app/HomeScreen;->mCheckPerm()V

    .line 92
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v2, v3, :cond_0

    .line 95
    new-instance v2, Landroid/support/v4/view/ViewPager;

    invoke-direct {v2, p0}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    .line 96
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    const v3, 0x7f070037

    invoke-virtual {v2, v3}, Landroid/support/v4/view/ViewPager;->setId(I)V

    .line 97
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/HomeScreen;->setContentView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->actionBar:Landroid/app/ActionBar;

    .line 100
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v2, v7}, Landroid/app/ActionBar;->setNavigationMode(I)V

    .line 102
    new-instance v2, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;-><init>(Lcom/cerience/reader/app/HomeScreen;Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;Landroid/support/v4/view/ViewPager;)V

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    .line 105
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f04012d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 106
    .local v1, "title":Ljava/lang/String;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 107
    .local v0, "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 108
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Landroid/app/ActionBar;->newTab()Landroid/app/ActionBar$Tab;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/ActionBar$Tab;->setText(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    move-result-object v3

    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/app/ActionBar$Tab;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 111
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    new-instance v0, Landroid/os/Bundle;

    .end local v0    # "args":Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 113
    .restart local v0    # "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 114
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Landroid/app/ActionBar;->newTab()Landroid/app/ActionBar$Tab;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/ActionBar$Tab;->setText(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    move-result-object v3

    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/app/ActionBar$Tab;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 117
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 118
    new-instance v0, Landroid/os/Bundle;

    .end local v0    # "args":Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 119
    .restart local v0    # "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 120
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->actionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Landroid/app/ActionBar;->newTab()Landroid/app/ActionBar$Tab;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/ActionBar$Tab;->setText(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    move-result-object v3

    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/app/ActionBar$Tab;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 157
    :goto_0
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->performStartupChecks(Landroid/content/Context;)V

    .line 158
    return-void

    .line 124
    .end local v0    # "args":Landroid/os/Bundle;
    .end local v1    # "title":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/HomeScreen;->requestWindowFeature(I)Z

    .line 125
    const v2, 0x7f03001a

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/HomeScreen;->setContentView(I)V

    .line 126
    const v2, 0x7f02002d

    invoke-virtual {p0, v6, v2}, Lcom/cerience/reader/app/HomeScreen;->setFeatureDrawableResource(II)V

    .line 127
    const v2, 0x1020012

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/HomeScreen;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TabHost;

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    .line 128
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->setup()V

    .line 129
    const v2, 0x7f070037

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/HomeScreen;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/support/v4/view/ViewPager;

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    .line 130
    new-instance v2, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    iget-object v4, p0, Lcom/cerience/reader/app/HomeScreen;->viewPager:Landroid/support/v4/view/ViewPager;

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;-><init>(Lcom/cerience/reader/app/HomeScreen;Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;Landroid/support/v4/view/ViewPager;)V

    iput-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    .line 133
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f04012d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 134
    .restart local v1    # "title":Ljava/lang/String;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 135
    .restart local v0    # "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 136
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v3, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 137
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f020075

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 136
    invoke-virtual {v3, v1, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 138
    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    .line 136
    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 141
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 142
    new-instance v0, Landroid/os/Bundle;

    .end local v0    # "args":Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 143
    .restart local v0    # "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 144
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v3, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 145
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f020074

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 144
    invoke-virtual {v3, v1, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 146
    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    .line 144
    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 149
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 150
    new-instance v0, Landroid/os/Bundle;

    .end local v0    # "args":Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 151
    .restart local v0    # "args":Landroid/os/Bundle;
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 152
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->tabsAdapter:Lcom/cerience/reader/app/HomeScreen$TabsAdapter;

    iget-object v3, p0, Lcom/cerience/reader/app/HomeScreen;->tabHost:Landroid/widget/TabHost;

    invoke-virtual {v3, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 153
    invoke-virtual {p0}, Lcom/cerience/reader/app/HomeScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f020073

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 152
    invoke-virtual {v3, v1, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 154
    const-class v4, Lcom/cerience/reader/app/FilesFragment;

    .line 152
    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/app/HomeScreen$TabsAdapter;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    goto/16 :goto_0
.end method

.method public onItemsChanged()V
    .locals 1

    .prologue
    .line 188
    new-instance v0, Lcom/cerience/reader/app/HomeScreen$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/HomeScreen$1;-><init>(Lcom/cerience/reader/app/HomeScreen;)V

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/HomeScreen;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 199
    return-void
.end method

.method public onLayoutChanged()V
    .locals 4

    .prologue
    .line 203
    iget-object v2, p0, Lcom/cerience/reader/app/HomeScreen;->fragList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 209
    return-void

    .line 203
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 204
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Landroid/support/v4/app/Fragment;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FilesFragment;

    .line 205
    .local v0, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->isResumed()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 206
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/FilesFragment;->updateView([Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v1, 0x1

    .line 162
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    const v3, 0x7f070079

    if-ne v2, v3, :cond_0

    .line 166
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/cerience/reader/app/SettingsScreen;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 167
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "cache_settings"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 168
    const/16 v2, 0x2712

    invoke-virtual {p0, v0, v2}, Lcom/cerience/reader/app/HomeScreen;->startActivityForResult(Landroid/content/Intent;I)V

    .line 171
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return v1

    :cond_0
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    goto :goto_0
.end method

.method protected onResume()V
    .locals 3

    .prologue
    .line 176
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onResume()V

    .line 177
    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/cerience/reader/app/HomeScreen;->findFragment(I)Lcom/cerience/reader/app/FilesFragment;

    move-result-object v0

    .line 178
    .local v0, "fragment":Lcom/cerience/reader/app/FilesFragment;
    if-eqz v0, :cond_0

    .line 179
    invoke-static {p0}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2, v0}, Lcom/cerience/reader/app/AccountManager;->resumeAuthentication(Landroid/app/Activity;Landroid/content/Intent;Lcom/cerience/reader/app/OperationListener;)V

    .line 181
    :cond_0
    return-void
.end method
